import 'package:delivery_history/data/models/delivery_customer_model.dart';
import 'package:delivery_history/domain/entities/delivery_customer_entity.dart';

extension DeliveryCustomerModelToEntity on DeliveryCustomerModel {
  DeliveryCustomerEntity toEntity() {
    return DeliveryCustomerEntity(
        customerId: customerId,
        name: name,
        phone: phone,
        location: location,
        address: address);
  }
}

extension DeliveryCustomerEntityToModel on DeliveryCustomerEntity {
  DeliveryCustomerModel toModel() {
    return DeliveryCustomerModel(
        customerId: customerId,
        name: name,
        phone: phone,
        location: location,
        address: address);
  }
}
