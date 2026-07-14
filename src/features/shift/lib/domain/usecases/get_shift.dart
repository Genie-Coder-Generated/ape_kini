import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/domain/repositories/i_repositories/i_shift_repository.dart';
import 'package:shift/applications/data/models/shift_query.dart';

class GetShift implements IEitherUseCase<ShiftEntity, ShiftQuery> {
  final IShiftRepository _iShiftRepository;

  GetShift(this._iShiftRepository);

  @override
  Future<Either<IFailure, ShiftEntity>> call(ShiftQuery params) async =>
      _iShiftRepository.getShift(params);
}
