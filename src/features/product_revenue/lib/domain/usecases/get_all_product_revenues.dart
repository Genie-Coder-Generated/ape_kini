import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';

import '../entities/product_revenue_entity.dart';
import '../repositories/i_repositories/i_product_revenue_repository.dart';
import 'package:product_revenue/applications/data/models/product_revenue_list_query.dart';

class GetAllProductRevenues
    implements
        IEitherUseCase<List<ProductRevenueEntity>, ProductRevenueListQuery> {
  final IProductRevenueRepository _iProductRevenueRepository;

  GetAllProductRevenues(this._iProductRevenueRepository);

  @override
  Future<Either<IFailure, List<ProductRevenueEntity>>> call(
          ProductRevenueListQuery params) async =>
      _iProductRevenueRepository.getAllProductRevenues(params);
}
