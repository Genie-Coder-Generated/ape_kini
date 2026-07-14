import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery/view_models/edit_delivery_cubit/edit_delivery_cubit.dart';
import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/views/widgets/delivery_edit_form.dart';

class DeliveryEditScreen extends StatelessWidget {
  const DeliveryEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliverySelectionCubit, DeliverySelectionState>(
      builder: (context, state) {
        final DeliveryEntity? delivery = _getSelectedDelivery(state);

        return WidgetInitializer<DeliveryEntity?>(
          args: delivery,
          onInit: (entity) =>
              context.read<EditDeliveryCubit>().initialize(entity),
          // Delivery Edit Form to Add or Update Delivery Info
          child: DeliveryEditForm(delivery: delivery),
        );
      },
    );
  }

  DeliveryEntity? _getSelectedDelivery(DeliverySelectionState state) {
    return state is DeliverySelected ? state.deliveryEntity : null;
  }
}
