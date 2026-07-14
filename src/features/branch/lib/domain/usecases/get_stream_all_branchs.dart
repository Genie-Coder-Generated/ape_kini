import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:branch/domain/entities/branch_entity.dart';
import 'package:branch/domain/repositories/i_repositories/i_branch_repository.dart';
import 'package:branch/applications/data/models/branch_list_query.dart';

class GetStreamAllBranchs
    implements IOptionStreamUseCase<List<BranchEntity>, BranchListQuery> {
  final IBranchRepository _iBranchRepository;

  GetStreamAllBranchs(this._iBranchRepository);

  @override
  Option<Stream<List<BranchEntity>>> call(BranchListQuery params) =>
      _iBranchRepository.getStreamAllBranchs(params);
}
