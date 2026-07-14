import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/domain/repositories/i_repositories/i_due_repository.dart';
import 'package:due/applications/data/models/due_list_query.dart';

class GetStreamAllDues
    implements IOptionStreamUseCase<List<DueEntity>, DueListQuery> {
  final IDueRepository _iDueRepository;

  GetStreamAllDues(this._iDueRepository);

  @override
  Option<Stream<List<DueEntity>>> call(DueListQuery params) =>
      _iDueRepository.getStreamAllDues(params);
}
