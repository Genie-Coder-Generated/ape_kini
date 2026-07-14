import 'package:branch/data/enums/branch_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:branch/domain/entities/branch_entity.dart';
// import 'package:branch/branch.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:branch/domain/entities/operating_hours_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Branch entity from json and to json
part 'branch_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class BranchModel extends BranchEntity {
  const BranchModel({
    super.id,
    super.branchName,
    super.branchCode,
    super.phone,
    super.isMainBranch,
    super.createdAt,
    super.updatedAt,
    super.address,
    super.manager,
    super.operatingHours,
    super.status,
  });

  factory BranchModel.fromJson(Map<String, dynamic> json) =>
      _$BranchModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$BranchModelToJson(this);
}
