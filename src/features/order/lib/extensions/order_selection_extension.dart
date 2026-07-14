import 'package:order/domain/entities/order_entity.dart';
import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';

extension OrderSelectionExtension on OrderSelectionCubit {
  OrderEntity? get selectedOrder {
    final state = this.state;
    return state is OrderSelected ? state.orderEntity : null;
  }
}
