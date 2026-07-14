import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery/applications/data/models/delivery_image_data.dart';

import '../repositories/i_repositories/i_delivery_image_repository.dart';

class UploadDeliveryImage extends IEitherUseCase<String, DeliveryImageData> {
  final IDeliveryImageRepository _iDeliveryImageRepository;

  UploadDeliveryImage(this._iDeliveryImageRepository);

  @override
  Future<Either<IFailure, String>> call(DeliveryImageData params) async =>
      _iDeliveryImageRepository.uploadDeliveryImage(params);
}
