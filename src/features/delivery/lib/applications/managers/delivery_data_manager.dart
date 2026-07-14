import 'package:delivery/applications/data/models/delivery_delete_data.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';
import 'package:delivery/constants/delivery_txt_const.dart';
import 'package:delivery/domain/usecases/delete_delivery.dart';
import 'package:delivery/domain/usecases/save_delivery.dart';
import 'package:delivery/domain/usecases/update_delivery.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class DeliveryDataManager {
  final SaveDelivery saveDelivery;
  final UpdateDelivery updateDelivery;
  final DeleteDelivery deleteDelivery;

  DeliveryDataManager({
    required this.saveDelivery,
    required this.updateDelivery,
    required this.deleteDelivery,
  });

  Future<String?> saveDeliveryInfo({
    required DeliveryFormData deliveryFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveDelivery(
      deliveryFormData,
    );

    return eitherResponse.handleReport(
      successMsg: DeliveryTxtConst.deliverySavedSuccessfully,
    );
  }

  Future<void> updateDeliveryInfo({
    required DeliveryFormData deliveryFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateDelivery(
      deliveryFormData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryTxtConst.deliveryUpdatedSuccessfully,
    );
  }

  Future<void> deleteDeliveryInfo({
    required DeliveryDeleteData deliveryDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteDelivery(
      deliveryDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryTxtConst.deliveryDeletedSuccessfully,
    );
  }
}
