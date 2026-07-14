import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_category/applications/data/models/product_category_delete_data.dart';
import 'package:product_category/domain/repositories/i_repositories/i_product_category_repository.dart';

class DeleteProductCategory
    implements IEitherUseCase<bool, ProductCategoryDeleteData> {
  final IProductCategoryRepository _iProductCategoryRepository;

  DeleteProductCategory(this._iProductCategoryRepository);

  @override
  Future<Either<IFailure, bool>> call(ProductCategoryDeleteData params) async =>
      _iProductCategoryRepository.deleteProductCategory(params);
}
