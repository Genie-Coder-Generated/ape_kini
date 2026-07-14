import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_repository.dart';

class UpdateProductSubCategory
    implements IEitherUseCase<bool, ProductSubCategoryFormData> {
  final IProductSubCategoryRepository _iProductSubCategoryRepository;

  UpdateProductSubCategory(this._iProductSubCategoryRepository);

  @override
  Future<Either<IFailure, bool>> call(
          ProductSubCategoryFormData params) async =>
      _iProductSubCategoryRepository.updateProductSubCategory(params);
}
