import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/domain/repositories/i_repositories/i_product_category_repository.dart';
import 'package:product_category/applications/data/models/product_category_list_query.dart';

class GetStreamAllProductCategories
    implements
        IOptionStreamUseCase<List<ProductCategoryEntity>,
            ProductCategoryListQuery> {
  final IProductCategoryRepository _iProductCategoryRepository;

  GetStreamAllProductCategories(this._iProductCategoryRepository);

  @override
  Option<Stream<List<ProductCategoryEntity>>> call(
          ProductCategoryListQuery params) =>
      _iProductCategoryRepository.getStreamAllProductCategories(params);
}
