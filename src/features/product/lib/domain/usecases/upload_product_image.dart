import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product/applications/data/models/product_image_data.dart';

import '../repositories/i_repositories/i_product_image_repository.dart';

class UploadProductImage extends IEitherUseCase<String, ProductImageData> {
  final IProductImageRepository _iProductImageRepository;

  UploadProductImage(this._iProductImageRepository);

  @override
  Future<Either<IFailure, String>> call(ProductImageData params) async =>
      _iProductImageRepository.uploadProductImage(params);
}
