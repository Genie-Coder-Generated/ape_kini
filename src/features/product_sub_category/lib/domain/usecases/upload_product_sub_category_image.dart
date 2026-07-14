import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_image_data.dart';

import '../repositories/i_repositories/i_product_sub_category_image_repository.dart';

class UploadProductSubCategoryImage
    extends IEitherUseCase<String, ProductSubCategoryImageData> {
  final IProductSubCategoryImageRepository _iProductSubCategoryImageRepository;

  UploadProductSubCategoryImage(this._iProductSubCategoryImageRepository);

  @override
  Future<Either<IFailure, String>> call(
          ProductSubCategoryImageData params) async =>
      _iProductSubCategoryImageRepository.uploadProductSubCategoryImage(params);
}
