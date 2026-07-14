import 'package:json_annotation/json_annotation.dart';
import 'package:subscription/domain/entities/access_control_entity.dart';
// import 'package:subscription/subscription.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Subscription entity from json and to json
part 'access_control_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AccessControlModel extends AccessControlEntity {
  const AccessControlModel({
    super.readOnlyInGrace,
    super.allowExport,
  });

  factory AccessControlModel.fromJson(Map<String, dynamic> json) =>
      _$AccessControlModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AccessControlModelToJson(this);
}
