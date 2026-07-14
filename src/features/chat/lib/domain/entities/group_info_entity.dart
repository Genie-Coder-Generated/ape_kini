import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:chat/chat.dart';

// Auto generate Chat entity from json and to json
part 'group_info_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class GroupInfoEntity extends Equatable {
  // todo! create your required fields

  final String? imageUrl;

  final String? title;

  final String? description;

  const GroupInfoEntity({
    this.imageUrl,
    this.title,
    this.description,
  });

  GroupInfoEntity copyWith({
    String? imageUrl,
    String? title,
    String? description,
  }) {
    return GroupInfoEntity(
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      description: description ?? this.description,
    );
  }

  GroupInfoEntity copyWithImageInfo({
    required GroupInfoEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      imageUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory GroupInfoEntity.fromJson(Map<String, dynamic> json) =>
      _$GroupInfoEntityFromJson(json);

  Map<String, dynamic> toJson() => _$GroupInfoEntityToJson(this);

  @override
  List<Object?> get props => [
        imageUrl,
        title,
        description,
      ];
}
