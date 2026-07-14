import 'package:shop/data/models/contact_model.dart';
import 'package:shop/domain/entities/contact_entity.dart';

extension ContactModelToEntity on ContactModel {
  ContactEntity toEntity() {
    return ContactEntity(email: email, phone: phone, websiteUrl: websiteUrl);
  }
}

extension ContactEntityToModel on ContactEntity {
  ContactModel toModel() {
    return ContactModel(email: email, phone: phone, websiteUrl: websiteUrl);
  }
}
