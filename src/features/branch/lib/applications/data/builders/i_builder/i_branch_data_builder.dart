import 'package:branch/applications/data/models/branch_delete_data.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';
import 'package:branch/domain/entities/branch_entity.dart';

abstract class IBranchDataBuilder {
  /// Builds form data for saving or updating
  BranchFormData? buildFormData({
    required BranchEntity? branchEntity,
    required String? shopId,
  });

  /// Builds delete request data
  BranchDeleteData? buildDeleteData({
    required String? branchId,
    required String? shopId,
  });
}
