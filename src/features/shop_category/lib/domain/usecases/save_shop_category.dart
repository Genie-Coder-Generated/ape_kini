import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_category/applications/data/models/shop_category_form_data.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_repository.dart';

class SaveShopCategory implements IEitherUseCase<String, ShopCategoryFormData> {
  final IShopCategoryRepository _iShopCategoryRepository;

  SaveShopCategory(this._iShopCategoryRepository);

  @override
  Future<Either<IFailure, String>> call(ShopCategoryFormData params) async =>
      _iShopCategoryRepository.saveShopCategory(params);
}
