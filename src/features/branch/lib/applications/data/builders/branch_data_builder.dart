import 'package:branch/applications/data/models/branch_delete_data.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';
import 'package:branch/domain/entities/branch_entity.dart';

import 'i_builder/i_branch_data_builder.dart';

class BranchDataBuilder implements IBranchDataBuilder {
  const BranchDataBuilder();

  @override
  BranchFormData? buildFormData({
    required BranchEntity? branchEntity,
    required String? shopId,
  }) {
    if (branchEntity == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return BranchFormData(
      branchEntity: branchEntity,
      shopId: shopId,
    );
  }

  @override
  BranchDeleteData? buildDeleteData({
    required String? branchId,
    required String? shopId,
  }) {
    if (branchId == null || shopId == null || shopId.isEmpty) {
      return null;
    }

    return BranchDeleteData(
      branchId: branchId,
      shopId: shopId,
    );
  }
}
