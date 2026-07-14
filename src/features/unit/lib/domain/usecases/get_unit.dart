import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/domain/repositories/i_repositories/i_unit_repository.dart';
import 'package:unit/applications/data/models/unit_query.dart';

class GetUnit implements IEitherUseCase<UnitEntity, UnitQuery> {
  final IUnitRepository _iUnitRepository;

  GetUnit(this._iUnitRepository);

  @override
  Future<Either<IFailure, UnitEntity>> call(UnitQuery params) async =>
      _iUnitRepository.getUnit(params);
}
