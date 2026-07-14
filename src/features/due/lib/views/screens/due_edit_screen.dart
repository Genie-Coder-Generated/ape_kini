import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/view_models/edit_due_cubit/edit_due_cubit.dart';
import 'package:due/view_models/due_selection_cubit/due_selection_cubit.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/views/widgets/due_edit_form.dart';

class DueEditScreen extends StatelessWidget {
  const DueEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DueSelectionCubit, DueSelectionState>(
      builder: (context, state) {
        final DueEntity? due = _getSelectedDue(state);

        return WidgetInitializer<DueEntity?>(
          args: due,
          onInit: (entity) => context.read<EditDueCubit>().initialize(entity),
          // Due Edit Form to Add or Update Due Info
          child: DueEditForm(due: due),
        );
      },
    );
  }

  DueEntity? _getSelectedDue(DueSelectionState state) {
    return state is DueSelected ? state.dueEntity : null;
  }
}
