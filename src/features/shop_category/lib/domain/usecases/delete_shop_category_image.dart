import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_image_repository.dart';

class DeleteShopCategoryImage extends IEitherUseCase<bool, String> {
  final IShopCategoryImageRepository _iShopCategoryImageRepository;

  DeleteShopCategoryImage(this._iShopCategoryImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iShopCategoryImageRepository.deleteShopCategoryImage(params);
}
