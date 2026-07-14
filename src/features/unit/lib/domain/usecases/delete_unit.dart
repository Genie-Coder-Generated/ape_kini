import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:unit/applications/data/models/unit_delete_data.dart';
import 'package:unit/domain/repositories/i_repositories/i_unit_repository.dart';

class DeleteUnit implements IEitherUseCase<bool, UnitDeleteData> {
  final IUnitRepository _iUnitRepository;

  DeleteUnit(this._iUnitRepository);

  @override
  Future<Either<IFailure, bool>> call(UnitDeleteData params) async =>
      _iUnitRepository.deleteUnit(params);
}
