import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_history/applications/data/models/delivery_history_delete_data.dart';
import 'package:delivery_history/domain/repositories/i_repositories/i_delivery_history_repository.dart';

class DeleteDeliveryHistory
    implements IEitherUseCase<bool, DeliveryHistoryDeleteData> {
  final IDeliveryHistoryRepository _iDeliveryHistoryRepository;

  DeleteDeliveryHistory(this._iDeliveryHistoryRepository);

  @override
  Future<Either<IFailure, bool>> call(DeliveryHistoryDeleteData params) async =>
      _iDeliveryHistoryRepository.deleteDeliveryHistory(params);
}
