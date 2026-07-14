import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_repository.dart';

class UpdateShopProfile implements IEitherUseCase<bool, ShopProfileFormData> {
  final IShopProfileRepository _iShopProfileRepository;

  UpdateShopProfile(this._iShopProfileRepository);

  @override
  Future<Either<IFailure, bool>> call(ShopProfileFormData params) async =>
      _iShopProfileRepository.updateShopProfile(params);
}
