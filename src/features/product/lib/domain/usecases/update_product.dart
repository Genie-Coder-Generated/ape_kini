import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/domain/repositories/i_repositories/i_product_repository.dart';

class UpdateProduct implements IEitherUseCase<bool, ProductFormData> {
  final IProductRepository _iProductRepository;

  UpdateProduct(this._iProductRepository);

  @override
  Future<Either<IFailure, bool>> call(ProductFormData params) async =>
      _iProductRepository.updateProduct(params);
}
