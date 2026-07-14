import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/view_models/edit_batch_loss_cubit/edit_batch_loss_cubit.dart';
import 'package:batch_loss/view_models/batch_loss_selection_cubit/batch_loss_selection_cubit.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/views/widgets/batch_loss_edit_form.dart';

class BatchLossEditScreen extends StatelessWidget {
  const BatchLossEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatchLossSelectionCubit, BatchLossSelectionState>(
      builder: (context, state) {
        final BatchLossEntity? batchLoss = _getSelectedBatchLoss(state);

        return WidgetInitializer<BatchLossEntity?>(
          args: batchLoss,
          onInit: (entity) =>
              context.read<EditBatchLossCubit>().initialize(entity),
          // BatchLoss Edit Form to Add or Update BatchLoss Info
          child: BatchLossEditForm(batchLoss: batchLoss),
        );
      },
    );
  }

  BatchLossEntity? _getSelectedBatchLoss(BatchLossSelectionState state) {
    return state is BatchLossSelected ? state.batchLossEntity : null;
  }
}
