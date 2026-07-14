import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery/applications/data/models/delivery_delete_data.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_repository.dart';

class DeleteDelivery implements IEitherUseCase<bool, DeliveryDeleteData> {
  final IDeliveryRepository _iDeliveryRepository;

  DeleteDelivery(this._iDeliveryRepository);

  @override
  Future<Either<IFailure, bool>> call(DeliveryDeleteData params) async =>
      _iDeliveryRepository.deleteDelivery(params);
}
