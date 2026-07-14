import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:admin/applications/data/models/admin_form_data.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_repository.dart';

class SaveAdmin implements IEitherUseCase<String, AdminFormData> {
  final IAdminRepository _iAdminRepository;

  SaveAdmin(this._iAdminRepository);

  @override
  Future<Either<IFailure, String>> call(AdminFormData params) async =>
      _iAdminRepository.saveAdmin(params);
}
