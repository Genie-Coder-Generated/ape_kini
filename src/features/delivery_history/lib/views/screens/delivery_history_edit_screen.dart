import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:delivery_history/view_models/edit_delivery_history_cubit/edit_delivery_history_cubit.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/views/widgets/delivery_history_edit_form.dart';

class DeliveryHistoryEditScreen extends StatelessWidget {
  const DeliveryHistoryEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryHistorySelectionCubit,
        DeliveryHistorySelectionState>(
      builder: (context, state) {
        final DeliveryHistoryEntity? deliveryHistory =
            _getSelectedDeliveryHistory(state);

        return WidgetInitializer<DeliveryHistoryEntity?>(
          args: deliveryHistory,
          onInit: (entity) =>
              context.read<EditDeliveryHistoryCubit>().initialize(entity),
          // DeliveryHistory Edit Form to Add or Update DeliveryHistory Info
          child: DeliveryHistoryEditForm(deliveryHistory: deliveryHistory),
        );
      },
    );
  }

  DeliveryHistoryEntity? _getSelectedDeliveryHistory(
      DeliveryHistorySelectionState state) {
    return state is DeliveryHistorySelected
        ? state.deliveryHistoryEntity
        : null;
  }
}
