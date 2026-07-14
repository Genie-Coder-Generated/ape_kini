import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';
import 'package:inventory/applications/data/models/inventory_delete_data.dart';
import 'package:inventory/applications/data/models/inventory_list_query.dart';
import 'package:inventory/applications/data/models/inventory_query.dart';

import '../../entities/inventory_entity.dart';

abstract class IInventoryRepository {
  Future<Either<IFailure, String>> saveInventory(
      InventoryFormData inventoryFormData);
  Future<Either<IFailure, bool>> updateInventory(
      InventoryFormData inventoryFormData);
  Future<Either<IFailure, bool>> deleteInventory(
      InventoryDeleteData inventoryDeleteData);
  Future<Either<IFailure, InventoryEntity>> getInventory(
      InventoryQuery inventoryQuery);

  Option<Stream<List<InventoryEntity>>> getStreamAllInventories(
      InventoryListQuery inventoryListQuery);
}
