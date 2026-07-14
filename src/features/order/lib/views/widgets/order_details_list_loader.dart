import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/view_models/order_list_cubit/order_list_cubit.dart';
import 'package:order/views/widgets/order_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class OrderDetailsListLoader extends StatelessWidget {
  const OrderDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderListCubit, OrderListState>(
        bloc: context.read<OrderListCubit>()..loadAllOrders(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is OrderListLoaded) {
            final List<OrderEntity> orders = state.orderList;
            debugPrint('OrderList | orders length: ${orders.length}');

            return OrderDetailsListBuilder(orders: orders);
          } else if (state is OrderListLoading) {
            return const BuildLoading();
          } else if (state is OrderListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Order Available.');
          }
        });
  }
}
