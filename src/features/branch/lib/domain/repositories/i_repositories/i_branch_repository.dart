import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';
import 'package:branch/applications/data/models/branch_delete_data.dart';
import 'package:branch/applications/data/models/branch_list_query.dart';
import 'package:branch/applications/data/models/branch_query.dart';

import '../../entities/branch_entity.dart';

abstract class IBranchRepository {
  Future<Either<IFailure, String>> saveBranch(BranchFormData branchFormData);
  Future<Either<IFailure, bool>> updateBranch(BranchFormData branchFormData);
  Future<Either<IFailure, bool>> deleteBranch(
      BranchDeleteData branchDeleteData);
  Future<Either<IFailure, BranchEntity>> getBranch(BranchQuery branchQuery);

  Option<Stream<List<BranchEntity>>> getStreamAllBranchs(
      BranchListQuery branchListQuery);
}
