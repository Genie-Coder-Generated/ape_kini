import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_repository.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_list_query.dart';

class GetStreamAllProductSubCategories
    implements
        IOptionStreamUseCase<List<ProductSubCategoryEntity>,
            ProductSubCategoryListQuery> {
  final IProductSubCategoryRepository _iProductSubCategoryRepository;

  GetStreamAllProductSubCategories(this._iProductSubCategoryRepository);

  @override
  Option<Stream<List<ProductSubCategoryEntity>>> call(
          ProductSubCategoryListQuery params) =>
      _iProductSubCategoryRepository.getStreamAllProductSubCategories(params);
}
