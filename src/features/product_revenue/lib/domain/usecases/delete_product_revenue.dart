import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_revenue/applications/data/models/product_revenue_delete_data.dart';
import 'package:product_revenue/domain/repositories/i_repositories/i_product_revenue_repository.dart';

class DeleteProductRevenue
    implements IEitherUseCase<bool, ProductRevenueDeleteData> {
  final IProductRevenueRepository _iProductRevenueRepository;

  DeleteProductRevenue(this._iProductRevenueRepository);

  @override
  Future<Either<IFailure, bool>> call(ProductRevenueDeleteData params) async =>
      _iProductRevenueRepository.deleteProductRevenue(params);
}
