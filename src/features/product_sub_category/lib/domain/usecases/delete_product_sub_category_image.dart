import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_image_repository.dart';

class DeleteProductSubCategoryImage extends IEitherUseCase<bool, String> {
  final IProductSubCategoryImageRepository _iProductSubCategoryImageRepository;

  DeleteProductSubCategoryImage(this._iProductSubCategoryImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iProductSubCategoryImageRepository.deleteProductSubCategoryImage(params);
}
