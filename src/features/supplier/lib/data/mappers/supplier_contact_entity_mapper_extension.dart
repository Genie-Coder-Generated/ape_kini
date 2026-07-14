import 'package:supplier/data/models/supplier_contact_model.dart';
import 'package:supplier/domain/entities/supplier_contact_entity.dart';

extension SupplierContactModelToEntity on SupplierContactModel {
  SupplierContactEntity toEntity() {
    return SupplierContactEntity(
        contactPerson: contactPerson,
        designation: designation,
        email: email,
        phone: phone);
  }
}

extension SupplierContactEntityToModel on SupplierContactEntity {
  SupplierContactModel toModel() {
    return SupplierContactModel(
        contactPerson: contactPerson,
        designation: designation,
        email: email,
        phone: phone);
  }
}
