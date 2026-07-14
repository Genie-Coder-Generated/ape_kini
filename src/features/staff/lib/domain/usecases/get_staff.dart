import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_repository.dart';
import 'package:staff/applications/data/models/staff_query.dart';

class GetStaff implements IEitherUseCase<StaffEntity, StaffQuery> {
  final IStaffRepository _iStaffRepository;

  GetStaff(this._iStaffRepository);

  @override
  Future<Either<IFailure, StaffEntity>> call(StaffQuery params) async =>
      _iStaffRepository.getStaff(params);
}
