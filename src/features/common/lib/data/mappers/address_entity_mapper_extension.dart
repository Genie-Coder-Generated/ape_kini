import 'package:common/data/models/address_model.dart';
import 'package:common/domain/entities/address_entity.dart';

extension AddressModelToEntity on AddressModel {
  AddressEntity toEntity() {
    return AddressEntity(
        id: id,
        location: location,
        street: street,
        city: city,
        state: state,
        area: area,
        postalCode: postalCode,
        country: country);
  }
}

extension AddressEntityToModel on AddressEntity {
  AddressModel toModel() {
    return AddressModel(
        id: id,
        location: location,
        street: street,
        city: city,
        state: state,
        area: area,
        postalCode: postalCode,
        country: country);
  }
}
