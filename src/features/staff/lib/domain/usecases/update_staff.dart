import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_repository.dart';

class UpdateStaff implements IEitherUseCase<bool, StaffFormData> {
  final IStaffRepository _iStaffRepository;

  UpdateStaff(this._iStaffRepository);

  @override
  Future<Either<IFailure, bool>> call(StaffFormData params) async =>
      _iStaffRepository.updateStaff(params);
}
