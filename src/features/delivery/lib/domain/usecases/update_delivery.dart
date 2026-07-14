import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery/applications/data/models/delivery_form_data.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_repository.dart';

class UpdateDelivery implements IEitherUseCase<bool, DeliveryFormData> {
  final IDeliveryRepository _iDeliveryRepository;

  UpdateDelivery(this._iDeliveryRepository);

  @override
  Future<Either<IFailure, bool>> call(DeliveryFormData params) async =>
      _iDeliveryRepository.updateDelivery(params);
}
