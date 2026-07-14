import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/view_models/edit_order_cubit/edit_order_cubit.dart';
import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/views/widgets/order_edit_form.dart';

class OrderEditScreen extends StatelessWidget {
  const OrderEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderSelectionCubit, OrderSelectionState>(
      builder: (context, state) {
        final OrderEntity? order = _getSelectedOrder(state);

        return WidgetInitializer<OrderEntity?>(
          args: order,
          onInit: (entity) => context.read<EditOrderCubit>().initialize(entity),
          // Order Edit Form to Add or Update Order Info
          child: OrderEditForm(order: order),
        );
      },
    );
  }

  OrderEntity? _getSelectedOrder(OrderSelectionState state) {
    return state is OrderSelected ? state.orderEntity : null;
  }
}
