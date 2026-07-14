import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/domain/repositories/i_repositories/i_product_repository.dart';
import 'package:product/applications/data/models/product_list_query.dart';

class GetStreamAllProducts
    implements IOptionStreamUseCase<List<ProductEntity>, ProductListQuery> {
  final IProductRepository _iProductRepository;

  GetStreamAllProducts(this._iProductRepository);

  @override
  Option<Stream<List<ProductEntity>>> call(ProductListQuery params) =>
      _iProductRepository.getStreamAllProducts(params);
}
