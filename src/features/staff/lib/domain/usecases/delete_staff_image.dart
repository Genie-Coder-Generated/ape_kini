import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_image_repository.dart';

class DeleteStaffImage extends IEitherUseCase<bool, String> {
  final IStaffImageRepository _iStaffImageRepository;

  DeleteStaffImage(this._iStaffImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iStaffImageRepository.deleteStaffImage(params);
}
