import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';
import 'package:product_revenue/domain/repositories/i_repositories/i_product_revenue_repository.dart';

class UpdateProductRevenue
    implements IEitherUseCase<bool, ProductRevenueFormData> {
  final IProductRevenueRepository _iProductRevenueRepository;

  UpdateProductRevenue(this._iProductRevenueRepository);

  @override
  Future<Either<IFailure, bool>> call(ProductRevenueFormData params) async =>
      _iProductRevenueRepository.updateProductRevenue(params);
}
