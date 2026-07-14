import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_delete_data.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_repository.dart';

class DeleteProductSubCategory
    implements IEitherUseCase<bool, ProductSubCategoryDeleteData> {
  final IProductSubCategoryRepository _iProductSubCategoryRepository;

  DeleteProductSubCategory(this._iProductSubCategoryRepository);

  @override
  Future<Either<IFailure, bool>> call(
          ProductSubCategoryDeleteData params) async =>
      _iProductSubCategoryRepository.deleteProductSubCategory(params);
}
