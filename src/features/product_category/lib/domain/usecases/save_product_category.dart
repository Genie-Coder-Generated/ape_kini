import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';
import 'package:product_category/domain/repositories/i_repositories/i_product_category_repository.dart';

class SaveProductCategory
    implements IEitherUseCase<String, ProductCategoryFormData> {
  final IProductCategoryRepository _iProductCategoryRepository;

  SaveProductCategory(this._iProductCategoryRepository);

  @override
  Future<Either<IFailure, String>> call(ProductCategoryFormData params) async =>
      _iProductCategoryRepository.saveProductCategory(params);
}
