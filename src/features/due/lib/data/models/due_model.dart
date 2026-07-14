import 'package:json_annotation/json_annotation.dart';
import 'package:due/domain/entities/due_entity.dart';
// import 'package:due/due.dart';

import 'package:staff/domain/entities/staff_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Due entity from json and to json
part 'due_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DueModel extends DueEntity {
  const DueModel({
    super.id,
    super.imgUrl,
    super.details,
    super.amount,
    super.createdAt,
    super.updatedAt,
    super.createdBy,
  });

  factory DueModel.fromJson(Map<String, dynamic> json) =>
      _$DueModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DueModelToJson(this);
}
