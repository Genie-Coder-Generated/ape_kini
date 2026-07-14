import 'package:staff/data/enums/staff_role.dart';

import 'package:staff/data/enums/employment_status.dart';

import 'package:staff/data/enums/working_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:staff/domain/entities/staff_entity.dart';
// import 'package:staff/staff.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:staff/domain/entities/access_permission_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Staff entity from json and to json
part 'staff_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class StaffModel extends StaffEntity {
  const StaffModel({
    super.id,
    super.userId,
    super.imgUrl,
    super.name,
    super.email,
    super.phone,
    super.rating,
    super.isOnline,
    super.createdAt,
    super.updatedAt,
    super.address,
    super.accessPermission,
    super.staffRole,
    super.employmentStatus,
    super.workingStatus,
  });

  factory StaffModel.fromJson(Map<String, dynamic> json) =>
      _$StaffModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$StaffModelToJson(this);
}
