import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/domain/repositories/i_repositories/i_attendance_repository.dart';

class UpdateAttendance implements IEitherUseCase<bool, AttendanceFormData> {
  final IAttendanceRepository _iAttendanceRepository;

  UpdateAttendance(this._iAttendanceRepository);

  @override
  Future<Either<IFailure, bool>> call(AttendanceFormData params) async =>
      _iAttendanceRepository.updateAttendance(params);
}
