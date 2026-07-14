import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_history/applications/data/models/delivery_history_form_data.dart';
import 'package:delivery_history/domain/repositories/i_repositories/i_delivery_history_repository.dart';

class SaveDeliveryHistory
    implements IEitherUseCase<String, DeliveryHistoryFormData> {
  final IDeliveryHistoryRepository _iDeliveryHistoryRepository;

  SaveDeliveryHistory(this._iDeliveryHistoryRepository);

  @override
  Future<Either<IFailure, String>> call(DeliveryHistoryFormData params) async =>
      _iDeliveryHistoryRepository.saveDeliveryHistory(params);
}
