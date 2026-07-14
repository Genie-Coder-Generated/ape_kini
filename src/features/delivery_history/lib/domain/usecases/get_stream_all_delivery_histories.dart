import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/domain/repositories/i_repositories/i_delivery_history_repository.dart';
import 'package:delivery_history/applications/data/models/delivery_history_list_query.dart';

class GetStreamAllDeliveryHistories
    implements
        IOptionStreamUseCase<List<DeliveryHistoryEntity>,
            DeliveryHistoryListQuery> {
  final IDeliveryHistoryRepository _iDeliveryHistoryRepository;

  GetStreamAllDeliveryHistories(this._iDeliveryHistoryRepository);

  @override
  Option<Stream<List<DeliveryHistoryEntity>>> call(
          DeliveryHistoryListQuery params) =>
      _iDeliveryHistoryRepository.getStreamAllDeliveryHistories(params);
}
