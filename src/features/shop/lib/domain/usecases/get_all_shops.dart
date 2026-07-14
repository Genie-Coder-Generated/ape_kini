import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/shop_entity.dart';
import '../repositories/i_repositories/i_shop_repository.dart';
import 'package:shop/applications/data/models/shop_list_query.dart';

class GetAllShops implements IEitherUseCase<List<ShopEntity>, ShopListQuery> {
  final IShopRepository _iShopRepository;

  GetAllShops(this._iShopRepository);

  @override
  Future<Either<IFailure, List<ShopEntity>>> call(ShopListQuery params) async =>
      _iShopRepository.getAllShops(params);
}
