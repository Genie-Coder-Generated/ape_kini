import 'package:delivery_item/applications/data/models/delivery_item_delete_data.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';
import 'package:delivery_item/constants/delivery_item_txt_const.dart';
import 'package:delivery_item/domain/usecases/delete_delivery_item.dart';
import 'package:delivery_item/domain/usecases/save_delivery_item.dart';
import 'package:delivery_item/domain/usecases/update_delivery_item.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class DeliveryItemDataManager {
  final SaveDeliveryItem saveDeliveryItem;
  final UpdateDeliveryItem updateDeliveryItem;
  final DeleteDeliveryItem deleteDeliveryItem;

  DeliveryItemDataManager({
    required this.saveDeliveryItem,
    required this.updateDeliveryItem,
    required this.deleteDeliveryItem,
  });

  Future<String?> saveDeliveryItemInfo({
    required DeliveryItemFormData deliveryItemFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveDeliveryItem(
      deliveryItemFormData,
    );

    return eitherResponse.handleReport(
      successMsg: DeliveryItemTxtConst.deliveryItemSavedSuccessfully,
    );
  }

  Future<void> updateDeliveryItemInfo({
    required DeliveryItemFormData deliveryItemFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateDeliveryItem(
      deliveryItemFormData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryItemTxtConst.deliveryItemUpdatedSuccessfully,
    );
  }

  Future<void> deleteDeliveryItemInfo({
    required DeliveryItemDeleteData deliveryItemDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteDeliveryItem(
      deliveryItemDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryItemTxtConst.deliveryItemDeletedSuccessfully,
    );
  }
}
