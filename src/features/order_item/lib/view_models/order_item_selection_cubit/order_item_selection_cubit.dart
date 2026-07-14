import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:order_item/constants/order_item_router_path_const.dart';

// OrderItem selection state class
part 'order_item_selection_state.dart';

// Start OrderItem Selection Cubit from here
class OrderItemSelectionCubit extends Cubit<OrderItemSelectionState>
    implements Disposable {
  OrderItemSelectionCubit() : super(OrderItemSelectInitial());

  void selectOrderItem({required OrderItemEntity orderItemEntity}) {
    debugPrint(
        'SelectOrderItemCubit | selectOrderItem | ${orderItemEntity.toString()}');
    emit(OrderItemSelected(orderItemEntity));
  }

  void unSelectOrderItem() => emit(OrderItemUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
