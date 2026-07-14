import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/domain/repositories/i_repositories/i_delivery_address_repository.dart';
import 'package:delivery_address/applications/data/models/delivery_address_query.dart';

class GetDeliveryAddress
    implements IEitherUseCase<DeliveryAddressEntity, DeliveryAddressQuery> {
  final IDeliveryAddressRepository _iDeliveryAddressRepository;

  GetDeliveryAddress(this._iDeliveryAddressRepository);

  @override
  Future<Either<IFailure, DeliveryAddressEntity>> call(
          DeliveryAddressQuery params) async =>
      _iDeliveryAddressRepository.getDeliveryAddress(params);
}
