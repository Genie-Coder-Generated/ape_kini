import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_address/view_models/edit_delivery_address_cubit/edit_delivery_address_cubit.dart';
import 'package:delivery_address/view_models/delivery_address_selection_cubit/delivery_address_selection_cubit.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/views/widgets/delivery_address_edit_form.dart';

class DeliveryAddressEditScreen extends StatelessWidget {
  const DeliveryAddressEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryAddressSelectionCubit,
        DeliveryAddressSelectionState>(
      builder: (context, state) {
        final DeliveryAddressEntity? deliveryAddress =
            _getSelectedDeliveryAddress(state);

        return WidgetInitializer<DeliveryAddressEntity?>(
          args: deliveryAddress,
          onInit: (entity) =>
              context.read<EditDeliveryAddressCubit>().initialize(entity),
          // DeliveryAddress Edit Form to Add or Update DeliveryAddress Info
          child: DeliveryAddressEditForm(deliveryAddress: deliveryAddress),
        );
      },
    );
  }

  DeliveryAddressEntity? _getSelectedDeliveryAddress(
      DeliveryAddressSelectionState state) {
    return state is DeliveryAddressSelected
        ? state.deliveryAddressEntity
        : null;
  }
}
