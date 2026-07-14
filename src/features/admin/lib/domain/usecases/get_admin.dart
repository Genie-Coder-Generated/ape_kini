import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_repository.dart';
import 'package:admin/applications/data/models/admin_query.dart';

class GetAdmin implements IEitherUseCase<AdminEntity, AdminQuery> {
  final IAdminRepository _iAdminRepository;

  GetAdmin(this._iAdminRepository);

  @override
  Future<Either<IFailure, AdminEntity>> call(AdminQuery params) async =>
      _iAdminRepository.getAdmin(params);
}
