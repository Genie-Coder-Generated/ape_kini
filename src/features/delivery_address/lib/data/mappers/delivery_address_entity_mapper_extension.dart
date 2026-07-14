import 'package:delivery_address/data/models/delivery_address_model.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

extension DeliveryAddressModelToEntity on DeliveryAddressModel {
  DeliveryAddressEntity toEntity() {
    return DeliveryAddressEntity(
        id: id, label: label, location: location, address: address);
  }
}

extension DeliveryAddressEntityToModel on DeliveryAddressEntity {
  DeliveryAddressModel toModel() {
    return DeliveryAddressModel(
        id: id, label: label, location: location, address: address);
  }
}
