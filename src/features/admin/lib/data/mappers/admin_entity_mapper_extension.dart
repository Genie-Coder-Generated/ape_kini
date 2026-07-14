import 'package:admin/data/models/admin_model.dart';
import 'package:admin/domain/entities/admin_entity.dart';

extension AdminModelToEntity on AdminModel {
  AdminEntity toEntity() {
    return AdminEntity(
        id: id,
        imgUrl: imgUrl,
        name: name,
        phone: phone,
        isAvailable: isAvailable,
        cratedAt: cratedAt,
        updatedAt: updatedAt,
        address: address);
  }
}

extension AdminEntityToModel on AdminEntity {
  AdminModel toModel() {
    return AdminModel(
        id: id,
        imgUrl: imgUrl,
        name: name,
        phone: phone,
        isAvailable: isAvailable,
        cratedAt: cratedAt,
        updatedAt: updatedAt,
        address: address);
  }
}
