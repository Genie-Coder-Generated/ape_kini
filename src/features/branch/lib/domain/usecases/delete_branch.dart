import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:branch/applications/data/models/branch_delete_data.dart';
import 'package:branch/domain/repositories/i_repositories/i_branch_repository.dart';

class DeleteBranch implements IEitherUseCase<bool, BranchDeleteData> {
  final IBranchRepository _iBranchRepository;

  DeleteBranch(this._iBranchRepository);

  @override
  Future<Either<IFailure, bool>> call(BranchDeleteData params) async =>
      _iBranchRepository.deleteBranch(params);
}
