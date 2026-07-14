import 'package:json_annotation/json_annotation.dart';
import 'package:chat/domain/entities/group_info_entity.dart';
// import 'package:chat/chat.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Chat entity from json and to json
part 'group_info_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class GroupInfoModel extends GroupInfoEntity {
  const GroupInfoModel({
    super.imageUrl,
    super.title,
    super.description,
  });

  factory GroupInfoModel.fromJson(Map<String, dynamic> json) =>
      _$GroupInfoModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$GroupInfoModelToJson(this);
}
