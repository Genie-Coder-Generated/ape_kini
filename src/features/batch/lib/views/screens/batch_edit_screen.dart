import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/view_models/edit_batch_cubit/edit_batch_cubit.dart';
import 'package:batch/view_models/batch_selection_cubit/batch_selection_cubit.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/views/widgets/batch_edit_form.dart';

class BatchEditScreen extends StatelessWidget {
  const BatchEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatchSelectionCubit, BatchSelectionState>(
      builder: (context, state) {
        final BatchEntity? batch = _getSelectedBatch(state);

        return WidgetInitializer<BatchEntity?>(
          args: batch,
          onInit: (entity) => context.read<EditBatchCubit>().initialize(entity),
          // Batch Edit Form to Add or Update Batch Info
          child: BatchEditForm(batch: batch),
        );
      },
    );
  }

  BatchEntity? _getSelectedBatch(BatchSelectionState state) {
    return state is BatchSelected ? state.batchEntity : null;
  }
}
