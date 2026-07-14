import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:admin/applications/data/models/admin_image_data.dart';

import '../repositories/i_repositories/i_admin_image_repository.dart';

class UploadAdminImage extends IEitherUseCase<String, AdminImageData> {
  final IAdminImageRepository _iAdminImageRepository;

  UploadAdminImage(this._iAdminImageRepository);

  @override
  Future<Either<IFailure, String>> call(AdminImageData params) async =>
      _iAdminImageRepository.uploadAdminImage(params);
}
