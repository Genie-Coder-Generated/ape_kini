import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_repository.dart';
import 'package:shop_category/applications/data/models/shop_category_query.dart';

class GetShopCategory
    implements IEitherUseCase<ShopCategoryEntity, ShopCategoryQuery> {
  final IShopCategoryRepository _iShopCategoryRepository;

  GetShopCategory(this._iShopCategoryRepository);

  @override
  Future<Either<IFailure, ShopCategoryEntity>> call(
          ShopCategoryQuery params) async =>
      _iShopCategoryRepository.getShopCategory(params);
}
