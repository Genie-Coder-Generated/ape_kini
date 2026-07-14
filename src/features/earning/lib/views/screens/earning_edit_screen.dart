import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/view_models/edit_earning_cubit/edit_earning_cubit.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/views/widgets/earning_edit_form.dart';

class EarningEditScreen extends StatelessWidget {
  const EarningEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EarningSelectionCubit, EarningSelectionState>(
      builder: (context, state) {
        final EarningEntity? earning = _getSelectedEarning(state);

        return WidgetInitializer<EarningEntity?>(
          args: earning,
          onInit: (entity) =>
              context.read<EditEarningCubit>().initialize(entity),
          // Earning Edit Form to Add or Update Earning Info
          child: EarningEditForm(earning: earning),
        );
      },
    );
  }

  EarningEntity? _getSelectedEarning(EarningSelectionState state) {
    return state is EarningSelected ? state.earningEntity : null;
  }
}
