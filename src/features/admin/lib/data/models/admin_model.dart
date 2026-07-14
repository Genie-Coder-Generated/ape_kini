import 'package:json_annotation/json_annotation.dart';
import 'package:admin/domain/entities/admin_entity.dart';
// import 'package:admin/admin.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Admin entity from json and to json
part 'admin_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AdminModel extends AdminEntity {
  const AdminModel({
    super.id,
    super.imgUrl,
    super.name,
    super.phone,
    super.isAvailable,
    super.cratedAt,
    super.updatedAt,
    super.address,
  });

  factory AdminModel.fromJson(Map<String, dynamic> json) =>
      _$AdminModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AdminModelToJson(this);
}
