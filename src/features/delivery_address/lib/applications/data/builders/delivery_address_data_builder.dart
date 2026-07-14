import 'package:delivery_address/applications/data/models/delivery_address_delete_data.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

import 'i_builder/i_delivery_address_data_builder.dart';

class DeliveryAddressDataBuilder implements IDeliveryAddressDataBuilder {
  const DeliveryAddressDataBuilder();

  @override
  DeliveryAddressFormData? buildFormData({
    required DeliveryAddressEntity? deliveryAddressEntity,
  }) {
    if (deliveryAddressEntity == null) {
      return null;
    }

    return DeliveryAddressFormData(
      deliveryAddressEntity: deliveryAddressEntity,
    );
  }

  @override
  DeliveryAddressDeleteData? buildDeleteData({
    required String? deliveryAddressId,
  }) {
    if (deliveryAddressId == null) {
      return null;
    }

    return DeliveryAddressDeleteData(
      deliveryAddressId: deliveryAddressId,
    );
  }
}
