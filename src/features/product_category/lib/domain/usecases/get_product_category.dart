import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/domain/repositories/i_repositories/i_product_category_repository.dart';
import 'package:product_category/applications/data/models/product_category_query.dart';

class GetProductCategory
    implements IEitherUseCase<ProductCategoryEntity, ProductCategoryQuery> {
  final IProductCategoryRepository _iProductCategoryRepository;

  GetProductCategory(this._iProductCategoryRepository);

  @override
  Future<Either<IFailure, ProductCategoryEntity>> call(
          ProductCategoryQuery params) async =>
      _iProductCategoryRepository.getProductCategory(params);
}
