import os
import re

def fix_file(path):
    with open(path, 'r') as f:
        content = f.read()

    # 1. Fix SnackBarUtils.show(context,, ...)
    content = content.replace("SnackBarUtils.show(context,,", "SnackBarUtils.show(context,")
    
    # 2. Fix the triple closing parens with erroneous comma/syntax for Result.fold or callbacks
    # Example: (error) => SnackBarUtils.show(context, _mapError(error)))),
    content = re.sub(r"SnackBarUtils\.show\(context, ([^)]+)\)\)\)\),", r"SnackBarUtils.show(context, \1));", content)
    content = re.sub(r"SnackBarUtils\.show\(context, ([^)]+)\)\)\)", r"SnackBarUtils.show(context, \1));", content)
    
    # 3. Fix truncated MaterialPageRoute/AddProductPage calls in InventoryPage
    # builder: (_) => AddProductPage(productDetail: detail, isError: true);
    content = content.replace("AddProductPage(productDetail: detail, isError: true);", "AddProductPage(productDetail: detail)));")
    content = content.replace("AddProductPage(, isError: true);", "AddProductPage()));")
    
    # 4. Fix parties_screen.dart specific broken line
    # ).showSnackBar(SnackBar(content: Text('${party.name} deleted', isError: true);
    content = re.sub(r"ScaffoldMessenger\.of\(\s*context,\s*\)\.showSnackBar\(SnackBar\(content: Text\('([^']+)'\), isError: true\);", 
                     r"SnackBarUtils.show(context, '\1', isError: true);", content)
    
    # 5. Fix remaining corrupted ScaffoldMessenger calls
    content = re.sub(r"ScaffoldMessenger\.of\(\s*context,\s*\)\.showSnackBar\(SnackBar\(content: Text\(([^)]+)\), isError: true\);",
                     r"SnackBarUtils.show(context, \1, isError: true);", content)

    # Specific fix for add_party_screen.dart line 180 (accidental isError: false at end of file snippet)
    content = content.replace("),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),),), isError: false);", ");")
    
    with open(path, 'w') as f:
        f.write(content)

# File-by-file surgical fixes for known broken files
files_to_fix = [
    'lib/src/features/home/transactions/presentation/screens/add_payment_in_screen.dart',
    'lib/src/features/home/parties/presentation/screens/add_party_screen.dart',
    'lib/src/features/home/parties/presentation/screens/parties_screen.dart',
    'lib/src/features/home/inventory/presentation/screens/inventory_screen.dart'
]

for f in files_to_fix:
    if os.path.exists(f):
        fix_file(f)
