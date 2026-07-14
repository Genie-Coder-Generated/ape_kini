import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/view_models/edit_order_item_cubit/edit_order_item_cubit.dart';
import 'package:order_item/view_models/order_item_selection_cubit/order_item_selection_cubit.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/views/widgets/order_item_edit_form.dart';

class OrderItemEditScreen extends StatelessWidget {
  const OrderItemEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderItemSelectionCubit, OrderItemSelectionState>(
      builder: (context, state) {
        final OrderItemEntity? orderItem = _getSelectedOrderItem(state);

        return WidgetInitializer<OrderItemEntity?>(
          args: orderItem,
          onInit: (entity) =>
              context.read<EditOrderItemCubit>().initialize(entity),
          // OrderItem Edit Form to Add or Update OrderItem Info
          child: OrderItemEditForm(orderItem: orderItem),
        );
      },
    );
  }

  OrderItemEntity? _getSelectedOrderItem(OrderItemSelectionState state) {
    return state is OrderItemSelected ? state.orderItemEntity : null;
  }
}
