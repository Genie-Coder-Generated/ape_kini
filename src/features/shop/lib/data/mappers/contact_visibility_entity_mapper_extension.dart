import 'package:shop/data/models/contact_visibility_model.dart';
import 'package:shop/domain/entities/contact_visibility_entity.dart';

extension ContactVisibilityModelToEntity on ContactVisibilityModel {
  ContactVisibilityEntity toEntity() {
    return ContactVisibilityEntity(showPhone: showPhone, showEmail: showEmail);
  }
}

extension ContactVisibilityEntityToModel on ContactVisibilityEntity {
  ContactVisibilityModel toModel() {
    return ContactVisibilityModel(showPhone: showPhone, showEmail: showEmail);
  }
}
