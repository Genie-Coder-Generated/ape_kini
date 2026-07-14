import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_category/applications/data/models/shop_category_delete_data.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_repository.dart';

class DeleteShopCategory
    implements IEitherUseCase<bool, ShopCategoryDeleteData> {
  final IShopCategoryRepository _iShopCategoryRepository;

  DeleteShopCategory(this._iShopCategoryRepository);

  @override
  Future<Either<IFailure, bool>> call(ShopCategoryDeleteData params) async =>
      _iShopCategoryRepository.deleteShopCategory(params);
}
