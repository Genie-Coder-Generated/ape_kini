import 'package:supplier/data/models/supplier_model.dart';
import 'package:supplier/domain/entities/supplier_entity.dart';

extension SupplierModelToEntity on SupplierModel {
  SupplierEntity toEntity() {
    return SupplierEntity(
        name: name, companyName: companyName, companyAddress: companyAddress);
  }
}

extension SupplierEntityToModel on SupplierEntity {
  SupplierModel toModel() {
    return SupplierModel(
        name: name, companyName: companyName, companyAddress: companyAddress);
  }
}
