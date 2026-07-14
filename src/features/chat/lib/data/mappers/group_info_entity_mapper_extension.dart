import 'package:chat/data/models/group_info_model.dart';
import 'package:chat/domain/entities/group_info_entity.dart';

extension GroupInfoModelToEntity on GroupInfoModel {
  GroupInfoEntity toEntity() {
    return GroupInfoEntity(
        imageUrl: imageUrl, title: title, description: description);
  }
}

extension GroupInfoEntityToModel on GroupInfoEntity {
  GroupInfoModel toModel() {
    return GroupInfoModel(
        imageUrl: imageUrl, title: title, description: description);
  }
}
