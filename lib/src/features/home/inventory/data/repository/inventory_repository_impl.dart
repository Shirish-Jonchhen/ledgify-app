import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

import '../../../../../core/databse_repositories/sync_logger.dart';
import '../../../../../core/errors/app_error.dart';
import '../../../../../core/helper/database_helper.dart';
import '../../../../../core/helper/storage_helper.dart';
import '../../domain/entities/product_creation_payload.dart';
import '../../domain/entities/product_detail.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/entities/product_unit_assignment.dart';
import '../../domain/repositories/inventory_repository.dart';

@LazySingleton(as: InventoryRepository)
class InventoryRepositoryImpl implements InventoryRepository {
  @override
  Future<Either<AppError, List<ProductEntity>>> fetchProducts() async {
    try {
      print('InventoryRepositoryImpl.fetchProducts');
      final orgId = await StorageHelper.getCompanyId;
      if (orgId == null) {
        return Right([]);
      }
      final records = await DatabaseHelper.query(
        'products',
        where: 'organization_id = ?',
        whereArgs: [orgId],
      );
      final products = records.map((row) {
        return ProductEntity(
          id: row['id']?.toString() ?? '',
          name: row['name']?.toString() ?? 'Unknown product',
          organizationId: row['organization_id']?.toString(),
          type: row['type']?.toString(),
          defaultSellingPrice: _parseAmount(row['default_selling_price']),
          costPrice: _parseAmount(row['cost_price']),
          stock: _parseAmount(row['stock']),
          createdAt: _parseDate(row['created_at']),
          updatedAt: _parseDate(row['updated_at']),
        );
      }).toList();
      print('InventoryRepositoryImpl.fetchProducts success');
      return Right(products);
    } catch (error) {
      print('InventoryRepositoryImpl.fetchProducts error: $error');
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, ProductEntity>> addProduct(
    ProductCreationPayload product,
  ) async {
    try {
      print('InventoryRepositoryImpl.addProduct ${product.toString()}');
      final nowIso = DateTime.now().toIso8601String();
      final productValues = {
        'id': product.id,
        'organization_id': product.organizationId,
        'name': product.name,
        'type': product.type,
        'default_selling_price': product.defaultSellingPrice,
        'cost_price': product.costPrice,
        'stock': product.stock,
        'created_at': nowIso,
        'updated_at': nowIso,
      };
      await DatabaseHelper.insert('products', productValues);
      await SyncLogger.log(
        tableName: 'products',
        operation: 'insert',
        values: productValues,
        triggerSync: false,
      );
      for (final unit in product.units) {
        final productUnitValues = {
          'id': const Uuid().v4(),
          'product_id': product.id,
          'unit_id': unit.unitId,
          'factor': unit.factor,
          'cost_price': unit.costPrice,
          'selling_price': unit.sellingPrice,
          'is_primary': unit.isPrimary ? 1 : 0,
          'created_at': nowIso,
          'updated_at': nowIso,
        };
        await DatabaseHelper.insert('product_units', productUnitValues);
        await SyncLogger.log(
          tableName: 'product_units',
          operation: 'insert',
          values: productUnitValues,
          triggerSync: false,
        );
      }
      final createdAt = DateTime.parse(nowIso);
      final entity = ProductEntity(
        id: product.id,
        name: product.name,
        organizationId: product.organizationId,
        type: product.type,
        defaultSellingPrice: product.defaultSellingPrice,
        costPrice: product.costPrice,
        stock: product.stock,
        createdAt: createdAt,
        updatedAt: createdAt,
      );
      print('InventoryRepositoryImpl.addProduct success');
      SyncLogger.triggerSync();
      return Right(entity);
    } catch (error) {
      print('InventoryRepositoryImpl.addProduct error: $error');
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, ProductDetail>> getProductDetail(String id) async {
    try {
      final productRows = await DatabaseHelper.rawQuery(
        'SELECT * FROM products WHERE id = ? LIMIT 1',
        [id],
      );
      if (productRows.isEmpty) {
        return Left(AppError.serverError(message: 'Product not found'));
      }
      final row = productRows.first;
      final product = ProductEntity(
        id: row['id']?.toString() ?? '',
        name: row['name']?.toString() ?? 'Unknown product',
        organizationId: row['organization_id']?.toString(),
        type: row['type']?.toString(),
        defaultSellingPrice: _parseAmount(row['default_selling_price']),
        costPrice: _parseAmount(row['cost_price']),
        stock: _parseAmount(row['stock']),
        createdAt: _parseDate(row['created_at']),
        updatedAt: _parseDate(row['updated_at']),
      );
      final unitRows = await DatabaseHelper.query(
        'product_units',
        where: 'product_id = ?',
        whereArgs: [id],
      );
      final units = unitRows.map((unitRow) {
        return ProductUnitDetail(
          id: unitRow['id']?.toString() ?? '',
          productId: unitRow['product_id']?.toString() ?? '',
          unitId: unitRow['unit_id']?.toString() ?? '',
          factor: _parseAmount(unitRow['factor']) ?? 0,
          costPrice: _parseAmount(unitRow['cost_price']) ?? 0,
          sellingPrice: _parseAmount(unitRow['selling_price']) ?? 0,
          isPrimary: (unitRow['is_primary']?.toString() ?? '0') == '1',
        );
      }).toList();
      return Right(ProductDetail(product: product, units: units));
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, ProductEntity>> updateProduct(
    ProductCreationPayload product,
  ) async {
    try {
      final nowIso = DateTime.now().toIso8601String();
      final values = {
        'name': product.name,
        'type': product.type,
        'default_selling_price': product.defaultSellingPrice,
        'cost_price': product.costPrice,
        'stock': product.stock,
        'updated_at': nowIso,
      };
      final updated = await DatabaseHelper.update(
        'products',
        values,
        where: 'id = ?',
        whereArgs: [product.id],
      );
      if (updated == 0) {
        return Left(AppError.serverError(message: 'Product not found'));
      }
      await DatabaseHelper.delete(
        'product_units',
        where: 'product_id = ?',
        whereArgs: [product.id],
      );
      await SyncLogger.log(
        tableName: 'product_units',
        operation: 'delete',
        whereArgs: {'product_id': product.id},
        triggerSync: false,
      );
      for (final unit in product.units) {
        final productUnitValues = {
          'id': const Uuid().v4(),
          'product_id': product.id,
          'unit_id': unit.unitId,
          'factor': unit.factor,
          'cost_price': unit.costPrice,
          'selling_price': unit.sellingPrice,
          'is_primary': unit.isPrimary ? 1 : 0,
          'created_at': nowIso,
          'updated_at': nowIso,
        };
        await DatabaseHelper.insert('product_units', productUnitValues);
        await SyncLogger.log(
          tableName: 'product_units',
          operation: 'insert',
          values: productUnitValues,
          triggerSync: false,
        );
      }
      final entity = ProductEntity(
        id: product.id,
        name: product.name,
        organizationId: product.organizationId,
        type: product.type,
        defaultSellingPrice: product.defaultSellingPrice,
        costPrice: product.costPrice,
        stock: product.stock,
        createdAt: DateTime.parse(nowIso),
        updatedAt: DateTime.parse(nowIso),
      );
      await SyncLogger.log(
        tableName: 'products',
        operation: 'update',
        values: {...values, 'id': product.id},
        triggerSync: false,
      );
      SyncLogger.triggerSync();
      return Right(entity);
    } catch (error) {
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  @override
  Future<Either<AppError, Unit>> deleteProduct(String id) async {
    try {
      print('InventoryRepositoryImpl.deleteProduct $id');
      if (await _hasLinkedStockTransactions(id)) {
        return Left(
          AppError.serverError(
            message: 'Cannot delete product while transactions exist.',
          ),
        );
      }
      final deleted = await DatabaseHelper.delete(
        'products',
        where: 'id = ?',
        whereArgs: [id],
      );
      print('InventoryRepositoryImpl.deleteProduct deleted rows: $deleted');
      if (deleted == 0) {
        return Left(
          AppError.serverError(message: 'No product found with id $id'),
        );
      }
      await SyncLogger.log(
        tableName: 'products',
        operation: 'delete',
        whereArgs: {'id': id},
      );
      return const Right(unit);
    } catch (error) {
      print('InventoryRepositoryImpl.deleteProduct error: $error');
      return Left(AppError.serverError(message: error.toString()));
    }
  }

  double? _parseAmount(dynamic value) {
    if (value == null) return null;
    if (value is num) return value.toDouble();
    return double.tryParse(value.toString());
  }

  DateTime? _parseDate(dynamic value) {
    if (value == null) return null;
    if (value is DateTime) return value;
    try {
      return DateTime.parse(value.toString());
    } catch (_) {
      return null;
    }
  }

  Future<bool> _hasLinkedStockTransactions(String productId) async {
    const query = '''
      SELECT COUNT(*) AS cnt
      FROM stock_ledgers
      WHERE product_id = ?
    ''';
    final result = await DatabaseHelper.rawQuery(query.replaceAll('\n', ' '), [
      productId,
    ]);
    if (result.isEmpty) return false;
    final count = int.tryParse(result.first['cnt']?.toString() ?? '0') ?? 0;
    return count > 0;
  }
}
