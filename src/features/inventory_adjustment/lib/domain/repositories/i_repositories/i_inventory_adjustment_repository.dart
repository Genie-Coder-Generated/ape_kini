import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_delete_data.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_list_query.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_query.dart';

import '../../entities/inventory_adjustment_entity.dart';

abstract class IInventoryAdjustmentRepository {
  Future<Either<IFailure, String>> saveInventoryAdjustment(
      InventoryAdjustmentFormData inventoryAdjustmentFormData);
  Future<Either<IFailure, bool>> updateInventoryAdjustment(
      InventoryAdjustmentFormData inventoryAdjustmentFormData);
  Future<Either<IFailure, bool>> deleteInventoryAdjustment(
      InventoryAdjustmentDeleteData inventoryAdjustmentDeleteData);
  Future<Either<IFailure, InventoryAdjustmentEntity>> getInventoryAdjustment(
      InventoryAdjustmentQuery inventoryAdjustmentQuery);

  Option<Stream<List<InventoryAdjustmentEntity>>>
      getStreamAllInventoryAdjustments(
          InventoryAdjustmentListQuery inventoryAdjustmentListQuery);
}
