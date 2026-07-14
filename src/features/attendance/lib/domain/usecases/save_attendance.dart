import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:attendance/applications/data/models/attendance_form_data.dart';
import 'package:attendance/domain/repositories/i_repositories/i_attendance_repository.dart';

class SaveAttendance implements IEitherUseCase<String, AttendanceFormData> {
  final IAttendanceRepository _iAttendanceRepository;

  SaveAttendance(this._iAttendanceRepository);

  @override
  Future<Either<IFailure, String>> call(AttendanceFormData params) async =>
      _iAttendanceRepository.saveAttendance(params);
}
