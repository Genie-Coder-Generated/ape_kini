import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_repository.dart';
import 'package:staff/applications/data/models/staff_list_query.dart';

class GetStreamAllStaffs
    implements IOptionStreamUseCase<List<StaffEntity>, StaffListQuery> {
  final IStaffRepository _iStaffRepository;

  GetStreamAllStaffs(this._iStaffRepository);

  @override
  Option<Stream<List<StaffEntity>>> call(StaffListQuery params) =>
      _iStaffRepository.getStreamAllStaffs(params);
}
