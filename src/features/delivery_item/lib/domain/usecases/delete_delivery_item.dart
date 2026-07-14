import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_item/applications/data/models/delivery_item_delete_data.dart';
import 'package:delivery_item/domain/repositories/i_repositories/i_delivery_item_repository.dart';

class DeleteDeliveryItem
    implements IEitherUseCase<bool, DeliveryItemDeleteData> {
  final IDeliveryItemRepository _iDeliveryItemRepository;

  DeleteDeliveryItem(this._iDeliveryItemRepository);

  @override
  Future<Either<IFailure, bool>> call(DeliveryItemDeleteData params) async =>
      _iDeliveryItemRepository.deleteDeliveryItem(params);
}
