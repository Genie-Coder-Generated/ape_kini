import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/view_models/order_item_list_cubit/order_item_list_cubit.dart';
import 'package:order_item/views/widgets/order_item_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class OrderItemDetailsListLoader extends StatelessWidget {
  const OrderItemDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderItemListCubit, OrderItemListState>(
        bloc: context.read<OrderItemListCubit>()..loadAllOrderItems(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is OrderItemListLoaded) {
            final List<OrderItemEntity> orderItems = state.orderItemList;
            debugPrint(
                'OrderItemList | orderItems length: ${orderItems.length}');

            return OrderItemDetailsListBuilder(orderItems: orderItems);
          } else if (state is OrderItemListLoading) {
            return const BuildLoading();
          } else if (state is OrderItemListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No OrderItem Available.');
          }
        });
  }
}
