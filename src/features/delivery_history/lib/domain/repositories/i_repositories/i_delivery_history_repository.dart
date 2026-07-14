import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';
import 'package:delivery_history/applications/data/models/delivery_history_delete_data.dart';
import 'package:delivery_history/applications/data/models/delivery_history_list_query.dart';
import 'package:delivery_history/applications/data/models/delivery_history_query.dart';

import '../../entities/delivery_history_entity.dart';

abstract class IDeliveryHistoryRepository {
  Future<Either<IFailure, String>> saveDeliveryHistory(
      DeliveryHistoryFormData deliveryHistoryFormData);
  Future<Either<IFailure, bool>> updateDeliveryHistory(
      DeliveryHistoryFormData deliveryHistoryFormData);
  Future<Either<IFailure, bool>> deleteDeliveryHistory(
      DeliveryHistoryDeleteData deliveryHistoryDeleteData);
  Future<Either<IFailure, DeliveryHistoryEntity>> getDeliveryHistory(
      DeliveryHistoryQuery deliveryHistoryQuery);

  Option<Stream<List<DeliveryHistoryEntity>>> getStreamAllDeliveryHistories(
      DeliveryHistoryListQuery deliveryHistoryListQuery);
}
