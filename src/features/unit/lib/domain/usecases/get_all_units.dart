import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/unit_entity.dart';
import '../repositories/i_repositories/i_unit_repository.dart';
import 'package:unit/applications/data/models/unit_list_query.dart';

class GetAllUnits implements IEitherUseCase<List<UnitEntity>, UnitListQuery> {
  final IUnitRepository _iUnitRepository;

  GetAllUnits(this._iUnitRepository);

  @override
  Future<Either<IFailure, List<UnitEntity>>> call(UnitListQuery params) async =>
      _iUnitRepository.getAllUnits(params);
}
