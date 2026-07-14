import 'package:shop/data/models/public_address_model.dart';
import 'package:shop/domain/entities/public_address_entity.dart';

extension PublicAddressModelToEntity on PublicAddressModel {
  PublicAddressEntity toEntity() {
    return PublicAddressEntity(area: area, city: city);
  }
}

extension PublicAddressEntityToModel on PublicAddressEntity {
  PublicAddressModel toModel() {
    return PublicAddressModel(area: area, city: city);
  }
}
