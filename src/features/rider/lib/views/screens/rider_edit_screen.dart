import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rider/view_models/edit_rider_cubit/edit_rider_cubit.dart';
import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/views/widgets/rider_edit_form.dart';

class RiderEditScreen extends StatelessWidget {
  const RiderEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RiderSelectionCubit, RiderSelectionState>(
      builder: (context, state) {
        final RiderEntity? rider = _getSelectedRider(state);

        return WidgetInitializer<RiderEntity?>(
          args: rider,
          onInit: (entity) => context.read<EditRiderCubit>().initialize(entity),
          // Rider Edit Form to Add or Update Rider Info
          child: RiderEditForm(rider: rider),
        );
      },
    );
  }

  RiderEntity? _getSelectedRider(RiderSelectionState state) {
    return state is RiderSelected ? state.riderEntity : null;
  }
}
