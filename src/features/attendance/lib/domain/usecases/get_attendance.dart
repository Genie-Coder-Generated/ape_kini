import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
import 'package:attendance/domain/repositories/i_repositories/i_attendance_repository.dart';
import 'package:attendance/applications/data/models/attendance_query.dart';

class GetAttendance
    implements IEitherUseCase<AttendanceEntity, AttendanceQuery> {
  final IAttendanceRepository _iAttendanceRepository;

  GetAttendance(this._iAttendanceRepository);

  @override
  Future<Either<IFailure, AttendanceEntity>> call(
          AttendanceQuery params) async =>
      _iAttendanceRepository.getAttendance(params);
}
