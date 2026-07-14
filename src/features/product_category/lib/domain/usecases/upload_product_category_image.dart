import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_category/applications/data/models/product_category_image_data.dart';

import '../repositories/i_repositories/i_product_category_image_repository.dart';

class UploadProductCategoryImage
    extends IEitherUseCase<String, ProductCategoryImageData> {
  final IProductCategoryImageRepository _iProductCategoryImageRepository;

  UploadProductCategoryImage(this._iProductCategoryImageRepository);

  @override
  Future<Either<IFailure, String>> call(
          ProductCategoryImageData params) async =>
      _iProductCategoryImageRepository.uploadProductCategoryImage(params);
}
