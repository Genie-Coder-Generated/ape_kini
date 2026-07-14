import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/view_models/edit_shift_cubit/edit_shift_cubit.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';
import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/views/widgets/shift_edit_form.dart';

class ShiftEditScreen extends StatelessWidget {
  const ShiftEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShiftSelectionCubit, ShiftSelectionState>(
      builder: (context, state) {
        final ShiftEntity? shift = _getSelectedShift(state);

        return WidgetInitializer<ShiftEntity?>(
          args: shift,
          onInit: (entity) => context.read<EditShiftCubit>().initialize(entity),
          // Shift Edit Form to Add or Update Shift Info
          child: ShiftEditForm(shift: shift),
        );
      },
    );
  }

  ShiftEntity? _getSelectedShift(ShiftSelectionState state) {
    return state is ShiftSelected ? state.shiftEntity : null;
  }
}
