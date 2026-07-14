import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:order/constants/order_router_path_const.dart';

// Order selection state class
part 'order_selection_state.dart';

// Start Order Selection Cubit from here
class OrderSelectionCubit extends Cubit<OrderSelectionState>
    implements Disposable {
  OrderSelectionCubit() : super(OrderSelectInitial());

  void selectOrder({required OrderEntity orderEntity}) {
    debugPrint('SelectOrderCubit | selectOrder | ${orderEntity.toString()}');
    emit(OrderSelected(orderEntity));
  }

  void unSelectOrder() => emit(OrderUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
