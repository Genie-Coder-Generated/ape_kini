import 'package:delivery_history/applications/data/models/delivery_history_delete_data.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';

abstract class IDeliveryHistoryDataBuilder {
  /// Builds form data for saving or updating
  DeliveryHistoryFormData? buildFormData({
    required DeliveryHistoryEntity? deliveryHistoryEntity,
    required String? riderId,
  });

  /// Builds delete request data
  DeliveryHistoryDeleteData? buildDeleteData({
    required String? deliveryHistoryId,
    required String? riderId,
  });
}
