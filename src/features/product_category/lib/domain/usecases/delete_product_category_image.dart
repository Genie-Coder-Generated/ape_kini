import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_category/domain/repositories/i_repositories/i_product_category_image_repository.dart';

class DeleteProductCategoryImage extends IEitherUseCase<bool, String> {
  final IProductCategoryImageRepository _iProductCategoryImageRepository;

  DeleteProductCategoryImage(this._iProductCategoryImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iProductCategoryImageRepository.deleteProductCategoryImage(params);
}
