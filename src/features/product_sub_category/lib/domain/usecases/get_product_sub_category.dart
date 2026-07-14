import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_repository.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_query.dart';

class GetProductSubCategory
    implements
        IEitherUseCase<ProductSubCategoryEntity, ProductSubCategoryQuery> {
  final IProductSubCategoryRepository _iProductSubCategoryRepository;

  GetProductSubCategory(this._iProductSubCategoryRepository);

  @override
  Future<Either<IFailure, ProductSubCategoryEntity>> call(
          ProductSubCategoryQuery params) async =>
      _iProductSubCategoryRepository.getProductSubCategory(params);
}
