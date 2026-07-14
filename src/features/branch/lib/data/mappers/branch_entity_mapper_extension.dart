import 'package:branch/data/models/branch_model.dart';
import 'package:branch/domain/entities/branch_entity.dart';

extension BranchModelToEntity on BranchModel {
  BranchEntity toEntity() {
    return BranchEntity(
        id: id,
        branchName: branchName,
        branchCode: branchCode,
        phone: phone,
        isMainBranch: isMainBranch,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        manager: manager,
        operatingHours: operatingHours,
        status: status);
  }
}

extension BranchEntityToModel on BranchEntity {
  BranchModel toModel() {
    return BranchModel(
        id: id,
        branchName: branchName,
        branchCode: branchCode,
        phone: phone,
        isMainBranch: isMainBranch,
        createdAt: createdAt,
        updatedAt: updatedAt,
        address: address,
        manager: manager,
        operatingHours: operatingHours,
        status: status);
  }
}
