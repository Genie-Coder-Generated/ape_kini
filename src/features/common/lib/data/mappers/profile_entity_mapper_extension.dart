import 'package:common/data/models/profile_model.dart';
import 'package:common/domain/entities/profile_entity.dart';

extension ProfileModelToEntity on ProfileModel {
  ProfileEntity toEntity() {
    return ProfileEntity(
        id: id, imgUrl: imgUrl, name: name, phone: phone, address: address);
  }
}

extension ProfileEntityToModel on ProfileEntity {
  ProfileModel toModel() {
    return ProfileModel(
        id: id, imgUrl: imgUrl, name: name, phone: phone, address: address);
  }
}
