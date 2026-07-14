import 'package:delivery_address/applications/data/models/delivery_address_delete_data.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

abstract class IDeliveryAddressDataBuilder {
  /// Builds form data for saving or updating
  DeliveryAddressFormData? buildFormData({
    required DeliveryAddressEntity? deliveryAddressEntity,
  });

  /// Builds delete request data
  DeliveryAddressDeleteData? buildDeleteData({
    required String? deliveryAddressId,
  });
}
