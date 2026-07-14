import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/domain/repositories/i_repositories/i_shop_repository.dart';
import 'package:shop/applications/data/models/shop_query.dart';

class GetShop implements IEitherUseCase<ShopEntity, ShopQuery> {
  final IShopRepository _iShopRepository;

  GetShop(this._iShopRepository);

  @override
  Future<Either<IFailure, ShopEntity>> call(ShopQuery params) async =>
      _iShopRepository.getShop(params);
}
