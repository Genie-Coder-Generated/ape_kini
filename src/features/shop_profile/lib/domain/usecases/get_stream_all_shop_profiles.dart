import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_repository.dart';
import 'package:shop_profile/applications/data/models/shop_profile_list_query.dart';

class GetStreamAllShopProfiles
    implements
        IOptionStreamUseCase<List<ShopProfileEntity>, ShopProfileListQuery> {
  final IShopProfileRepository _iShopProfileRepository;

  GetStreamAllShopProfiles(this._iShopProfileRepository);

  @override
  Option<Stream<List<ShopProfileEntity>>> call(ShopProfileListQuery params) =>
      _iShopProfileRepository.getStreamAllShopProfiles(params);
}
