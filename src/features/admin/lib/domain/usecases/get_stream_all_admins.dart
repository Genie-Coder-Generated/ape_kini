import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_repository.dart';
import 'package:admin/applications/data/models/admin_list_query.dart';

class GetStreamAllAdmins
    implements IOptionStreamUseCase<List<AdminEntity>, AdminListQuery> {
  final IAdminRepository _iAdminRepository;

  GetStreamAllAdmins(this._iAdminRepository);

  @override
  Option<Stream<List<AdminEntity>>> call(AdminListQuery params) =>
      _iAdminRepository.getStreamAllAdmins(params);
}
