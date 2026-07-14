import 'package:inventory/applications/data/models/inventory_delete_data.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';
import 'package:inventory/constants/inventory_txt_const.dart';
import 'package:inventory/domain/usecases/delete_inventory.dart';
import 'package:inventory/domain/usecases/save_inventory.dart';
import 'package:inventory/domain/usecases/update_inventory.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class InventoryDataManager {
  final SaveInventory saveInventory;
  final UpdateInventory updateInventory;
  final DeleteInventory deleteInventory;

  InventoryDataManager({
    required this.saveInventory,
    required this.updateInventory,
    required this.deleteInventory,
  });

  Future<String?> saveInventoryInfo({
    required InventoryFormData inventoryFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveInventory(
      inventoryFormData,
    );

    return eitherResponse.handleReport(
      successMsg: InventoryTxtConst.inventorySavedSuccessfully,
    );
  }

  Future<void> updateInventoryInfo({
    required InventoryFormData inventoryFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateInventory(
      inventoryFormData,
    );

    eitherResponse.handleReport(
      successMsg: InventoryTxtConst.inventoryUpdatedSuccessfully,
    );
  }

  Future<void> deleteInventoryInfo({
    required InventoryDeleteData inventoryDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteInventory(
      inventoryDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: InventoryTxtConst.inventoryDeletedSuccessfully,
    );
  }
}
