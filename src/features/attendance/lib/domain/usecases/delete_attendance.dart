import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:attendance/applications/data/models/attendance_delete_data.dart';
import 'package:attendance/domain/repositories/i_repositories/i_attendance_repository.dart';

class DeleteAttendance implements IEitherUseCase<bool, AttendanceDeleteData> {
  final IAttendanceRepository _iAttendanceRepository;

  DeleteAttendance(this._iAttendanceRepository);

  @override
  Future<Either<IFailure, bool>> call(AttendanceDeleteData params) async =>
      _iAttendanceRepository.deleteAttendance(params);
}
