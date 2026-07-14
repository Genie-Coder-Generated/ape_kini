import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/domain/repositories/i_repositories/i_delivery_history_repository.dart';
import 'package:delivery_history/applications/data/models/delivery_history_query.dart';

class GetDeliveryHistory
    implements IEitherUseCase<DeliveryHistoryEntity, DeliveryHistoryQuery> {
  final IDeliveryHistoryRepository _iDeliveryHistoryRepository;

  GetDeliveryHistory(this._iDeliveryHistoryRepository);

  @override
  Future<Either<IFailure, DeliveryHistoryEntity>> call(
          DeliveryHistoryQuery params) async =>
      _iDeliveryHistoryRepository.getDeliveryHistory(params);
}
