import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/domain/repositories/i_repositories/i_delivery_address_repository.dart';
import 'package:delivery_address/applications/data/models/delivery_address_list_query.dart';

class GetStreamAllDeliveryAddresss
    implements
        IOptionStreamUseCase<List<DeliveryAddressEntity>,
            DeliveryAddressListQuery> {
  final IDeliveryAddressRepository _iDeliveryAddressRepository;

  GetStreamAllDeliveryAddresss(this._iDeliveryAddressRepository);

  @override
  Option<Stream<List<DeliveryAddressEntity>>> call(
          DeliveryAddressListQuery params) =>
      _iDeliveryAddressRepository.getStreamAllDeliveryAddresss(params);
}
