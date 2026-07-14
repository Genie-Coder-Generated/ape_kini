import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/domain/repositories/i_repositories/i_shift_repository.dart';
import 'package:shift/applications/data/models/shift_list_query.dart';

class GetStreamAllShifts
    implements IOptionStreamUseCase<List<ShiftEntity>, ShiftListQuery> {
  final IShiftRepository _iShiftRepository;

  GetStreamAllShifts(this._iShiftRepository);

  @override
  Option<Stream<List<ShiftEntity>>> call(ShiftListQuery params) =>
      _iShiftRepository.getStreamAllShifts(params);
}
