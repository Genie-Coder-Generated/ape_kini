import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/domain/repositories/i_repositories/i_product_repository.dart';
import 'package:product/applications/data/models/product_query.dart';

class GetProduct implements IEitherUseCase<ProductEntity, ProductQuery> {
  final IProductRepository _iProductRepository;

  GetProduct(this._iProductRepository);

  @override
  Future<Either<IFailure, ProductEntity>> call(ProductQuery params) async =>
      _iProductRepository.getProduct(params);
}
