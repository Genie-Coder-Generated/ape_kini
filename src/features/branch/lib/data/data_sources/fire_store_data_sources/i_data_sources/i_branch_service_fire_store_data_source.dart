import 'package:branch/data/models/branch_model.dart';
import 'package:branch/domain/entities/branch_entity.dart';

abstract class IBranchServiceFireStoreDataSource {
  Future<String?> saveBranch({
    required BranchModel branch,
    required String shopId,
  });

  Future<bool> updateBranch({
    required BranchModel branch,
    required String shopId,
  });

  Future<bool> deleteBranch({
    required String branchId,
    required String shopId,
  });

  Future<BranchEntity?> getBranch({
    required String branchId,
    required String shopId,
  });

  Stream<List<BranchEntity>>? getStreamAllBranchs({
    required String shopId,
  });
}
