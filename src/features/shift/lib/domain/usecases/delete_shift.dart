import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shift/applications/data/models/shift_delete_data.dart';
import 'package:shift/domain/repositories/i_repositories/i_shift_repository.dart';

class DeleteShift implements IEitherUseCase<bool, ShiftDeleteData> {
  final IShiftRepository _iShiftRepository;

  DeleteShift(this._iShiftRepository);

  @override
  Future<Either<IFailure, bool>> call(ShiftDeleteData params) async =>
      _iShiftRepository.deleteShift(params);
}
