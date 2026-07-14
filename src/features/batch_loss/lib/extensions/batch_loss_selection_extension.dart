import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/view_models/batch_loss_selection_cubit/batch_loss_selection_cubit.dart';

extension BatchLossSelectionExtension on BatchLossSelectionCubit {
  BatchLossEntity? get selectedBatchLoss {
    final state = this.state;
    return state is BatchLossSelected ? state.batchLossEntity : null;
  }
}
