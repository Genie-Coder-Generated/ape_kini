import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/domain/repositories/i_repositories/i_unit_repository.dart';

class UpdateUnit implements IEitherUseCase<bool, UnitFormData> {
  final IUnitRepository _iUnitRepository;

  UpdateUnit(this._iUnitRepository);

  @override
  Future<Either<IFailure, bool>> call(UnitFormData params) async =>
      _iUnitRepository.updateUnit(params);
}
