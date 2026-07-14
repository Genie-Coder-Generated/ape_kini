import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_repository.dart';

class SaveStaff implements IEitherUseCase<String, StaffFormData> {
  final IStaffRepository _iStaffRepository;

  SaveStaff(this._iStaffRepository);

  @override
  Future<Either<IFailure, String>> call(StaffFormData params) async =>
      _iStaffRepository.saveStaff(params);
}
