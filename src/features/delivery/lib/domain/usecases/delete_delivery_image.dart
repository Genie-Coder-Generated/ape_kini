import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_image_repository.dart';

class DeleteDeliveryImage extends IEitherUseCase<bool, String> {
  final IDeliveryImageRepository _iDeliveryImageRepository;

  DeleteDeliveryImage(this._iDeliveryImageRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iDeliveryImageRepository.deleteDeliveryImage(params);
}
