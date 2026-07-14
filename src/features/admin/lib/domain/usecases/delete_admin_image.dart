import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_image_repository.dart';

class DeleteAdminImage extends IEitherUseCase<bool, String> {
  final IAdminImageRepository _iAdminImageRepository;

  DeleteAdminImage(this._iAdminImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iAdminImageRepository.deleteAdminImage(params);
}
