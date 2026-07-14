import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product/applications/data/models/product_delete_data.dart';
import 'package:product/domain/repositories/i_repositories/i_product_repository.dart';

class DeleteProduct implements IEitherUseCase<bool, ProductDeleteData> {
  final IProductRepository _iProductRepository;

  DeleteProduct(this._iProductRepository);

  @override
  Future<Either<IFailure, bool>> call(ProductDeleteData params) async =>
      _iProductRepository.deleteProduct(params);
}
