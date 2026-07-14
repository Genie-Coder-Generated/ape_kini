import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_repository.dart';
import 'package:shop_profile/applications/data/models/shop_profile_query.dart';

class GetShopProfile
    implements IEitherUseCase<ShopProfileEntity, ShopProfileQuery> {
  final IShopProfileRepository _iShopProfileRepository;

  GetShopProfile(this._iShopProfileRepository);

  @override
  Future<Either<IFailure, ShopProfileEntity>> call(
          ShopProfileQuery params) async =>
      _iShopProfileRepository.getShopProfile(params);
}
