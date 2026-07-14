import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:admin/applications/data/models/admin_delete_data.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_repository.dart';

class DeleteAdmin implements IEitherUseCase<bool, AdminDeleteData> {
  final IAdminRepository _iAdminRepository;

  DeleteAdmin(this._iAdminRepository);

  @override
  Future<Either<IFailure, bool>> call(AdminDeleteData params) async =>
      _iAdminRepository.deleteAdmin(params);
}
