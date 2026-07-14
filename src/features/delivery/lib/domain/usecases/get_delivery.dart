import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_repository.dart';
import 'package:delivery/applications/data/models/delivery_query.dart';

class GetDelivery implements IEitherUseCase<DeliveryEntity, DeliveryQuery> {
  final IDeliveryRepository _iDeliveryRepository;

  GetDelivery(this._iDeliveryRepository);

  @override
  Future<Either<IFailure, DeliveryEntity>> call(DeliveryQuery params) async =>
      _iDeliveryRepository.getDelivery(params);
}
