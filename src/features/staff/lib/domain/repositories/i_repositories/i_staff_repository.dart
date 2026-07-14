import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:staff/applications/data/models/staff_form_data.dart';
import 'package:staff/applications/data/models/staff_delete_data.dart';
import 'package:staff/applications/data/models/staff_list_query.dart';
import 'package:staff/applications/data/models/staff_query.dart';

import '../../entities/staff_entity.dart';

abstract class IStaffRepository {
  Future<Either<IFailure, String>> saveStaff(StaffFormData staffFormData);
  Future<Either<IFailure, bool>> updateStaff(StaffFormData staffFormData);
  Future<Either<IFailure, bool>> deleteStaff(StaffDeleteData staffDeleteData);
  Future<Either<IFailure, StaffEntity>> getStaff(StaffQuery staffQuery);

  Option<Stream<List<StaffEntity>>> getStreamAllStaffs(
      StaffListQuery staffListQuery);
}
