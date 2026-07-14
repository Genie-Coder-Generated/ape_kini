import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/domain/repositories/i_repositories/i_product_revenue_repository.dart';
import 'package:product_revenue/applications/data/models/product_revenue_query.dart';

class GetProductRevenue
    implements IEitherUseCase<ProductRevenueEntity, ProductRevenueQuery> {
  final IProductRevenueRepository _iProductRevenueRepository;

  GetProductRevenue(this._iProductRevenueRepository);

  @override
  Future<Either<IFailure, ProductRevenueEntity>> call(
          ProductRevenueQuery params) async =>
      _iProductRevenueRepository.getProductRevenue(params);
}
