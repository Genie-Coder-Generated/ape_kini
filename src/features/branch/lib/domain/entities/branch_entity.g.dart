// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BranchEntity _$BranchEntityFromJson(
  Map<String, dynamic> json,
) =>
    BranchEntity(
      id: json['id'] as String?,
      branchName: json['branchName'] as String?,
      branchCode: json['branchCode'] as String?,
      phone: json['phone'] as String?,
      isMainBranch: json['isMainBranch'] as bool?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      manager: json['manager'] == null
          ? null
          : ProfileEntity.fromJson(
              json['manager'] as Map<String, dynamic>,
            ),
      operatingHours: json['operatingHours'] == null
          ? null
          : OperatingHoursEntity.fromJson(
              json['operatingHours'] as Map<String, dynamic>,
            ),
      status: json['status'] as BranchStatus?,
    );

Map<String, dynamic> _$BranchEntityToJson(
  BranchEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('branchName', instance.branchName);

  writeNotNull('branchCode', instance.branchCode);

  writeNotNull('phone', instance.phone);

  writeNotNull('isMainBranch', instance.isMainBranch);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('address', instance.address);

  writeNotNull('manager', instance.manager);

  writeNotNull('operatingHours', instance.operatingHours);

  writeNotNull('status', instance.status);

  return val;
}
