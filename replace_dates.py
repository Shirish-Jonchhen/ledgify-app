import os
import re

reports_dir = "/Users/shirish/NexSys_Innovation/eBizTrack/e_biz_track_app/lib/src/features/home/reports/presentation/screens"
tx_repo_path = "/Users/shirish/NexSys_Innovation/eBizTrack/e_biz_track_app/lib/src/features/home/transactions/data/repository/transaction_repository_impl.dart"

def replace_in_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()

    original = content

    # Replace WHERE conditions (t.created_at >= ?)
    content = re.sub(r't\.created_at\s*>=', 'COALESCE(t.transaction_date, t.created_at) >=', content)
    content = re.sub(r't\.created_at\s*<=', 'COALESCE(t.transaction_date, t.created_at) <=', content)
    
    # Replace single created_at (like in party ledger where there is no alias)
    # Be careful not to replace it if it's already COALESCE
    content = re.sub(r'(?<!COALESCE\(t\.transaction_date, )(?<!COALESCE\(transaction_date, )created_at\s*>=', 'COALESCE(transaction_date, created_at) >=', content)
    content = re.sub(r'(?<!COALESCE\(t\.transaction_date, )(?<!COALESCE\(transaction_date, )created_at\s*<=', 'COALESCE(transaction_date, created_at) <=', content)

    # Replace ORDER BY
    content = re.sub(r'ORDER BY t\.created_at DESC', 'ORDER BY COALESCE(t.transaction_date, t.created_at) DESC', content)
    content = re.sub(r'ORDER BY t\.created_at ASC', 'ORDER BY COALESCE(t.transaction_date, t.created_at) ASC', content)
    
    content = re.sub(r'ORDER BY created_at DESC', 'ORDER BY COALESCE(transaction_date, created_at) DESC', content)
    content = re.sub(r'ORDER BY created_at ASC', 'ORDER BY COALESCE(transaction_date, created_at) ASC', content)

    if original != content:
        with open(filepath, 'w') as f:
            f.write(content)
        print(f"Updated {os.path.basename(filepath)}")

for filename in os.listdir(reports_dir):
    if filename.endswith(".dart"):
        replace_in_file(os.path.join(reports_dir, filename))

# Also fix the transaction repository query
with open(tx_repo_path, 'r') as f:
    tx_content = f.read()

new_tx_content = tx_content.replace(
    'ORDER BY t.transaction_date DESC, t.created_at DESC, t.id DESC',
    'ORDER BY COALESCE(t.transaction_date, t.created_at) DESC, t.id DESC'
)

if new_tx_content != tx_content:
    with open(tx_repo_path, 'w') as f:
        f.write(new_tx_content)
    print("Updated transaction_repository_impl.dart sorting logic")

