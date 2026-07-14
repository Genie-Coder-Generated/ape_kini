import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_address/applications/data/models/delivery_address_form_data.dart';
import 'package:delivery_address/domain/repositories/i_repositories/i_delivery_address_repository.dart';

class UpdateDeliveryAddress
    implements IEitherUseCase<bool, DeliveryAddressFormData> {
  final IDeliveryAddressRepository _iDeliveryAddressRepository;

  UpdateDeliveryAddress(this._iDeliveryAddressRepository);

  @override
  Future<Either<IFailure, bool>> call(DeliveryAddressFormData params) async =>
      _iDeliveryAddressRepository.updateDeliveryAddress(params);
}
