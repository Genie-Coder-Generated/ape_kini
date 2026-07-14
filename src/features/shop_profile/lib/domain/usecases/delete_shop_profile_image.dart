import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_image_repository.dart';

class DeleteShopProfileImage extends IEitherUseCase<bool, String> {
  final IShopProfileImageRepository _iShopProfileImageRepository;

  DeleteShopProfileImage(this._iShopProfileImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iShopProfileImageRepository.deleteShopProfileImage(params);
}
