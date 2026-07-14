import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:branch/applications/data/models/branch_form_data.dart';
import 'package:branch/domain/repositories/i_repositories/i_branch_repository.dart';

class SaveBranch implements IEitherUseCase<String, BranchFormData> {
  final IBranchRepository _iBranchRepository;

  SaveBranch(this._iBranchRepository);

  @override
  Future<Either<IFailure, String>> call(BranchFormData params) async =>
      _iBranchRepository.saveBranch(params);
}
