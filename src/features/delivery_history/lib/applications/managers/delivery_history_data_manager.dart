import 'package:delivery_history/applications/data/models/delivery_history_delete_data.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';
import 'package:delivery_history/constants/delivery_history_txt_const.dart';
import 'package:delivery_history/domain/usecases/delete_delivery_history.dart';
import 'package:delivery_history/domain/usecases/save_delivery_history.dart';
import 'package:delivery_history/domain/usecases/update_delivery_history.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class DeliveryHistoryDataManager {
  final SaveDeliveryHistory saveDeliveryHistory;
  final UpdateDeliveryHistory updateDeliveryHistory;
  final DeleteDeliveryHistory deleteDeliveryHistory;

  DeliveryHistoryDataManager({
    required this.saveDeliveryHistory,
    required this.updateDeliveryHistory,
    required this.deleteDeliveryHistory,
  });

  Future<String?> saveDeliveryHistoryInfo({
    required DeliveryHistoryFormData deliveryHistoryFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveDeliveryHistory(
      deliveryHistoryFormData,
    );

    return eitherResponse.handleReport(
      successMsg: DeliveryHistoryTxtConst.deliveryHistorySavedSuccessfully,
    );
  }

  Future<void> updateDeliveryHistoryInfo({
    required DeliveryHistoryFormData deliveryHistoryFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateDeliveryHistory(
      deliveryHistoryFormData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryHistoryTxtConst.deliveryHistoryUpdatedSuccessfully,
    );
  }

  Future<void> deleteDeliveryHistoryInfo({
    required DeliveryHistoryDeleteData deliveryHistoryDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteDeliveryHistory(
      deliveryHistoryDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: DeliveryHistoryTxtConst.deliveryHistoryDeletedSuccessfully,
    );
  }
}
