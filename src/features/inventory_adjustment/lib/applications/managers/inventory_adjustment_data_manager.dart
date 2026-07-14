import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_delete_data.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_txt_const.dart';
import 'package:inventory_adjustment/domain/usecases/delete_inventory_adjustment.dart';
import 'package:inventory_adjustment/domain/usecases/save_inventory_adjustment.dart';
import 'package:inventory_adjustment/domain/usecases/update_inventory_adjustment.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class InventoryAdjustmentDataManager {
  final SaveInventoryAdjustment saveInventoryAdjustment;
  final UpdateInventoryAdjustment updateInventoryAdjustment;
  final DeleteInventoryAdjustment deleteInventoryAdjustment;

  InventoryAdjustmentDataManager({
    required this.saveInventoryAdjustment,
    required this.updateInventoryAdjustment,
    required this.deleteInventoryAdjustment,
  });

  Future<String?> saveInventoryAdjustmentInfo({
    required InventoryAdjustmentFormData inventoryAdjustmentFormData,
  }) async {
    final Either<IFailure, String> eitherResponse =
        await saveInventoryAdjustment(
      inventoryAdjustmentFormData,
    );

    return eitherResponse.handleReport(
      successMsg:
          InventoryAdjustmentTxtConst.inventoryAdjustmentSavedSuccessfully,
    );
  }

  Future<void> updateInventoryAdjustmentInfo({
    required InventoryAdjustmentFormData inventoryAdjustmentFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await updateInventoryAdjustment(
      inventoryAdjustmentFormData,
    );

    eitherResponse.handleReport(
      successMsg:
          InventoryAdjustmentTxtConst.inventoryAdjustmentUpdatedSuccessfully,
    );
  }

  Future<void> deleteInventoryAdjustmentInfo({
    required InventoryAdjustmentDeleteData inventoryAdjustmentDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse =
        await deleteInventoryAdjustment(
      inventoryAdjustmentDeleteData,
    );

    eitherResponse.handleReport(
      successMsg:
          InventoryAdjustmentTxtConst.inventoryAdjustmentDeletedSuccessfully,
    );
  }
}
