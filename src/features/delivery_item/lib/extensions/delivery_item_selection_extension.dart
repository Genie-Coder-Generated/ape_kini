import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';

extension DeliveryItemSelectionExtension on DeliveryItemSelectionCubit {
  DeliveryItemEntity? get selectedDeliveryItem {
    final state = this.state;
    return state is DeliveryItemSelected ? state.deliveryItemEntity : null;
  }
}
