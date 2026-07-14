import 'package:staff/data/enums/staff_role.dart';

import 'package:staff/data/enums/employment_status.dart';

import 'package:staff/data/enums/working_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:staff/staff.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:staff/domain/entities/access_permission_entity.dart';

// Auto generate Staff entity from json and to json
part 'staff_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class StaffEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? userId;

  final String? imgUrl;

  final String? name;

  final String? email;

  final String? phone;

  @JsonKey(defaultValue: 0)
  final double? rating;

  @JsonKey(defaultValue: true)
  final bool? isOnline;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final AddressEntity? address;

  final AccessPermissionEntity? accessPermission;

  final StaffRole? staffRole;

  final EmploymentStatus? employmentStatus;

  final WorkingStatus? workingStatus;

  const StaffEntity({
    this.id,
    this.userId,
    this.imgUrl,
    this.name,
    this.email,
    this.phone,
    this.rating,
    this.isOnline,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.accessPermission,
    this.staffRole,
    this.employmentStatus,
    this.workingStatus,
  });

  StaffEntity copyWith({
    String? id,
    String? userId,
    String? imgUrl,
    String? name,
    String? email,
    String? phone,
    double? rating,
    bool? isOnline,
    DateTime? createdAt,
    DateTime? updatedAt,
    AddressEntity? address,
    AccessPermissionEntity? accessPermission,
    StaffRole? staffRole,
    EmploymentStatus? employmentStatus,
    WorkingStatus? workingStatus,
  }) {
    return StaffEntity(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      rating: rating ?? this.rating,
      isOnline: isOnline ?? this.isOnline,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
      accessPermission: accessPermission ?? this.accessPermission,
      staffRole: staffRole ?? this.staffRole,
      employmentStatus: employmentStatus ?? this.employmentStatus,
      workingStatus: workingStatus ?? this.workingStatus,
    );
  }

  StaffEntity copyWithImageInfo({
    required StaffEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      userId: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory StaffEntity.fromJson(Map<String, dynamic> json) =>
      _$StaffEntityFromJson(json);

  Map<String, dynamic> toJson() => _$StaffEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        userId,
        imgUrl,
        name,
        email,
        phone,
        rating,
        isOnline,
        createdAt,
        updatedAt,
        address,
        accessPermission,
        staffRole,
        employmentStatus,
        workingStatus,
      ];
}
