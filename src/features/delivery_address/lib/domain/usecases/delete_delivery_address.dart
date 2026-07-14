import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_address/applications/data/models/delivery_address_delete_data.dart';
import 'package:delivery_address/domain/repositories/i_repositories/i_delivery_address_repository.dart';

class DeleteDeliveryAddress
    implements IEitherUseCase<bool, DeliveryAddressDeleteData> {
  final IDeliveryAddressRepository _iDeliveryAddressRepository;

  DeleteDeliveryAddress(this._iDeliveryAddressRepository);

  @override
  Future<Either<IFailure, bool>> call(DeliveryAddressDeleteData params) async =>
      _iDeliveryAddressRepository.deleteDeliveryAddress(params);
}
