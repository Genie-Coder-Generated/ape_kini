import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_repository.dart';
import 'package:delivery/applications/data/models/delivery_list_query.dart';

class GetStreamAllDeliveries
    implements IOptionStreamUseCase<List<DeliveryEntity>, DeliveryListQuery> {
  final IDeliveryRepository _iDeliveryRepository;

  GetStreamAllDeliveries(this._iDeliveryRepository);

  @override
  Option<Stream<List<DeliveryEntity>>> call(DeliveryListQuery params) =>
      _iDeliveryRepository.getStreamAllDeliveries(params);
}
