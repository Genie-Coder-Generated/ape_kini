import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shift/applications/data/models/shift_form_data.dart';
import 'package:shift/domain/repositories/i_repositories/i_shift_repository.dart';

class UpdateShift implements IEitherUseCase<bool, ShiftFormData> {
  final IShiftRepository _iShiftRepository;

  UpdateShift(this._iShiftRepository);

  @override
  Future<Either<IFailure, bool>> call(ShiftFormData params) async =>
      _iShiftRepository.updateShift(params);
}
