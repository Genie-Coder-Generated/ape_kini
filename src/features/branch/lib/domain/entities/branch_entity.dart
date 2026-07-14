import 'package:branch/data/enums/branch_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:branch/branch.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:branch/domain/entities/operating_hours_entity.dart';

// Auto generate Branch entity from json and to json
part 'branch_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BranchEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? branchName;

  final String? branchCode;

  final String? phone;

  @JsonKey(defaultValue: true)
  final bool? isMainBranch;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final AddressEntity? address;

  final ProfileEntity? manager;

  final OperatingHoursEntity? operatingHours;

  final BranchStatus? status;

  const BranchEntity({
    this.id,
    this.branchName,
    this.branchCode,
    this.phone,
    this.isMainBranch,
    this.createdAt,
    this.updatedAt,
    this.address,
    this.manager,
    this.operatingHours,
    this.status,
  });

  BranchEntity copyWith({
    String? id,
    String? branchName,
    String? branchCode,
    String? phone,
    bool? isMainBranch,
    DateTime? createdAt,
    DateTime? updatedAt,
    AddressEntity? address,
    ProfileEntity? manager,
    OperatingHoursEntity? operatingHours,
    BranchStatus? status,
  }) {
    return BranchEntity(
      id: id ?? this.id,
      branchName: branchName ?? this.branchName,
      branchCode: branchCode ?? this.branchCode,
      phone: phone ?? this.phone,
      isMainBranch: isMainBranch ?? this.isMainBranch,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      address: address ?? this.address,
      manager: manager ?? this.manager,
      operatingHours: operatingHours ?? this.operatingHours,
      status: status ?? this.status,
    );
  }

  factory BranchEntity.fromJson(Map<String, dynamic> json) =>
      _$BranchEntityFromJson(json);

  Map<String, dynamic> toJson() => _$BranchEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        branchName,
        branchCode,
        phone,
        isMainBranch,
        createdAt,
        updatedAt,
        address,
        manager,
        operatingHours,
        status,
      ];
}
