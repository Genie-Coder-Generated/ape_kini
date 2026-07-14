import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:staff/applications/data/models/staff_image_data.dart';

import '../repositories/i_repositories/i_staff_image_repository.dart';

class UploadStaffImage extends IEitherUseCase<String, StaffImageData> {
  final IStaffImageRepository _iStaffImageRepository;

  UploadStaffImage(this._iStaffImageRepository);

  @override
  Future<Either<IFailure, String>> call(StaffImageData params) async =>
      _iStaffImageRepository.uploadStaffImage(params);
}
