import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_image_repository.dart';

class DeleteRiderImage extends IEitherUseCase<bool, String> {
  final IRiderImageRepository _iRiderImageRepository;

  DeleteRiderImage(this._iRiderImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iRiderImageRepository.deleteRiderImage(params);
}
