import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_repository.dart';

class UpdateAdmin implements IEitherUseCase<bool, AdminFormData> {
  final IAdminRepository _iAdminRepository;

  UpdateAdmin(this._iAdminRepository);

  @override
  Future<Either<IFailure, bool>> call(AdminFormData params) async =>
      _iAdminRepository.updateAdmin(params);
}
