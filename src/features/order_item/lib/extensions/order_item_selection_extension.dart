import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/view_models/order_item_selection_cubit/order_item_selection_cubit.dart';

extension OrderItemSelectionExtension on OrderItemSelectionCubit {
  OrderItemEntity? get selectedOrderItem {
    final state = this.state;
    return state is OrderItemSelected ? state.orderItemEntity : null;
  }
}
