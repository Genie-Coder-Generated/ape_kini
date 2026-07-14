import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:product/domain/repositories/i_repositories/i_product_image_repository.dart';

class DeleteProductImage extends IEitherUseCase<bool, String> {
  final IProductImageRepository _iProductImageRepository;

  DeleteProductImage(this._iProductImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iProductImageRepository.deleteProductImage(params);
}
