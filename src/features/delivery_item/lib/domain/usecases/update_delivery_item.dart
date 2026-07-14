import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';
import 'package:delivery_item/domain/repositories/i_repositories/i_delivery_item_repository.dart';

class UpdateDeliveryItem implements IEitherUseCase<bool, DeliveryItemFormData> {
  final IDeliveryItemRepository _iDeliveryItemRepository;

  UpdateDeliveryItem(this._iDeliveryItemRepository);

  @override
  Future<Either<IFailure, bool>> call(DeliveryItemFormData params) async =>
      _iDeliveryItemRepository.updateDeliveryItem(params);
}
