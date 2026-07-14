import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/shop_category_entity.dart';
import '../repositories/i_repositories/i_shop_category_repository.dart';
import 'package:shop_category/applications/data/models/shop_category_list_query.dart';

class GetAllShopCategories
    implements IEitherUseCase<List<ShopCategoryEntity>, ShopCategoryListQuery> {
  final IShopCategoryRepository _iShopCategoryRepository;

  GetAllShopCategories(this._iShopCategoryRepository);

  @override
  Future<Either<IFailure, List<ShopCategoryEntity>>> call(
          ShopCategoryListQuery params) async =>
      _iShopCategoryRepository.getAllShopCategories(params);
}
