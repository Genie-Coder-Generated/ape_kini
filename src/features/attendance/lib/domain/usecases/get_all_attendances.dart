import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/attendance_entity.dart';
import '../repositories/i_repositories/i_attendance_repository.dart';
import 'package:attendance/applications/data/models/attendance_list_query.dart';

class GetAllAttendances
    implements IEitherUseCase<List<AttendanceEntity>, AttendanceListQuery> {
  final IAttendanceRepository _iAttendanceRepository;

  GetAllAttendances(this._iAttendanceRepository);

  @override
  Future<Either<IFailure, List<AttendanceEntity>>> call(
          AttendanceListQuery params) async =>
      _iAttendanceRepository.getAllAttendances(params);
}
