import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_repository.dart';

class UpdateShopCategory implements IEitherUseCase<bool, ShopCategoryFormData> {
  final IShopCategoryRepository _iShopCategoryRepository;

  UpdateShopCategory(this._iShopCategoryRepository);

  @override
  Future<Either<IFailure, bool>> call(ShopCategoryFormData params) async =>
      _iShopCategoryRepository.updateShopCategory(params);
}
