import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_item/view_models/edit_delivery_item_cubit/edit_delivery_item_cubit.dart';
import 'package:delivery_item/view_models/delivery_item_selection_cubit/delivery_item_selection_cubit.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/views/widgets/delivery_item_edit_form.dart';

class DeliveryItemEditScreen extends StatelessWidget {
  const DeliveryItemEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryItemSelectionCubit, DeliveryItemSelectionState>(
      builder: (context, state) {
        final DeliveryItemEntity? deliveryItem =
            _getSelectedDeliveryItem(state);

        return WidgetInitializer<DeliveryItemEntity?>(
          args: deliveryItem,
          onInit: (entity) =>
              context.read<EditDeliveryItemCubit>().initialize(entity),
          // DeliveryItem Edit Form to Add or Update DeliveryItem Info
          child: DeliveryItemEditForm(deliveryItem: deliveryItem),
        );
      },
    );
  }

  DeliveryItemEntity? _getSelectedDeliveryItem(
      DeliveryItemSelectionState state) {
    return state is DeliveryItemSelected ? state.deliveryItemEntity : null;
  }
}
