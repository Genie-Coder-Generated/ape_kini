import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:unit/applications/data/models/unit_form_data.dart';
import 'package:unit/domain/repositories/i_repositories/i_unit_repository.dart';

class SaveUnit implements IEitherUseCase<String, UnitFormData> {
  final IUnitRepository _iUnitRepository;

  SaveUnit(this._iUnitRepository);

  @override
  Future<Either<IFailure, String>> call(UnitFormData params) async =>
      _iUnitRepository.saveUnit(params);
}
