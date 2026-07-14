import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/domain/repositories/i_repositories/i_branch_repository.dart';
import 'package:branch/applications/data/models/branch_query.dart';

class GetBranch implements IEitherUseCase<BranchEntity, BranchQuery> {
  final IBranchRepository _iBranchRepository;

  GetBranch(this._iBranchRepository);

  @override
  Future<Either<IFailure, BranchEntity>> call(BranchQuery params) async =>
      _iBranchRepository.getBranch(params);
}
