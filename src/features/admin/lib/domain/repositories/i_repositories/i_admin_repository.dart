import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/applications/data/models/admin_delete_data.dart';
import 'package:admin/applications/data/models/admin_list_query.dart';
import 'package:admin/applications/data/models/admin_query.dart';

import '../../entities/admin_entity.dart';

abstract class IAdminRepository {
  Future<Either<IFailure, String>> saveAdmin(AdminFormData adminFormData);
  Future<Either<IFailure, bool>> updateAdmin(AdminFormData adminFormData);
  Future<Either<IFailure, bool>> deleteAdmin(AdminDeleteData adminDeleteData);
  Future<Either<IFailure, AdminEntity>> getAdmin(AdminQuery adminQuery);

  Option<Stream<List<AdminEntity>>> getStreamAllAdmins(
      AdminListQuery adminListQuery);
}
