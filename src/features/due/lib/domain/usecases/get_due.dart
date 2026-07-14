import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/domain/repositories/i_repositories/i_due_repository.dart';
import 'package:due/applications/data/models/due_query.dart';

class GetDue implements IEitherUseCase<DueEntity, DueQuery> {
  final IDueRepository _iDueRepository;

  GetDue(this._iDueRepository);

  @override
  Future<Either<IFailure, DueEntity>> call(DueQuery params) async =>
      _iDueRepository.getDue(params);
}
