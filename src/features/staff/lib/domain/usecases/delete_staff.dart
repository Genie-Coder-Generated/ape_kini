import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:staff/applications/data/models/staff_delete_data.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_repository.dart';

class DeleteStaff implements IEitherUseCase<bool, StaffDeleteData> {
  final IStaffRepository _iStaffRepository;

  DeleteStaff(this._iStaffRepository);

  @override
  Future<Either<IFailure, bool>> call(StaffDeleteData params) async =>
      _iStaffRepository.deleteStaff(params);
}
