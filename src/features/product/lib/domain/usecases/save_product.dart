import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/domain/repositories/i_repositories/i_product_repository.dart';

class SaveProduct implements IEitherUseCase<String, ProductFormData> {
  final IProductRepository _iProductRepository;

  SaveProduct(this._iProductRepository);

  @override
  Future<Either<IFailure, String>> call(ProductFormData params) async =>
      _iProductRepository.saveProduct(params);
}
