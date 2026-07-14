import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/view_models/edit_unit_cubit/edit_unit_cubit.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';
import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/views/widgets/unit_edit_form.dart';

class UnitEditScreen extends StatelessWidget {
  const UnitEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UnitSelectionCubit, UnitSelectionState>(
      builder: (context, state) {
        final UnitEntity? unit = _getSelectedUnit(state);

        return WidgetInitializer<UnitEntity?>(
          args: unit,
          onInit: (entity) => context.read<EditUnitCubit>().initialize(entity),
          // Unit Edit Form to Add or Update Unit Info
          child: UnitEditForm(unit: unit),
        );
      },
    );
  }

  UnitEntity? _getSelectedUnit(UnitSelectionState state) {
    return state is UnitSelected ? state.unitEntity : null;
  }
}
