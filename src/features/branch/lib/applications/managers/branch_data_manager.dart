import 'package:branch/applications/data/models/branch_delete_data.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';
import 'package:branch/constants/branch_txt_const.dart';
import 'package:branch/domain/usecases/delete_branch.dart';
import 'package:branch/domain/usecases/save_branch.dart';
import 'package:branch/domain/usecases/update_branch.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class BranchDataManager {
  final SaveBranch saveBranch;
  final UpdateBranch updateBranch;
  final DeleteBranch deleteBranch;

  BranchDataManager({
    required this.saveBranch,
    required this.updateBranch,
    required this.deleteBranch,
  });

  Future<String?> saveBranchInfo({
    required BranchFormData branchFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveBranch(
      branchFormData,
    );

    return eitherResponse.handleReport(
      successMsg: BranchTxtConst.branchSavedSuccessfully,
    );
  }

  Future<void> updateBranchInfo({
    required BranchFormData branchFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateBranch(
      branchFormData,
    );

    eitherResponse.handleReport(
      successMsg: BranchTxtConst.branchUpdatedSuccessfully,
    );
  }

  Future<void> deleteBranchInfo({
    required BranchDeleteData branchDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteBranch(
      branchDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: BranchTxtConst.branchDeletedSuccessfully,
    );
  }
}
