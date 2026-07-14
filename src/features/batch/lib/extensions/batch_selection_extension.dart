import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/view_models/batch_selection_cubit/batch_selection_cubit.dart';

extension BatchSelectionExtension on BatchSelectionCubit {
  BatchEntity? get selectedBatch {
    final state = this.state;
    return state is BatchSelected ? state.batchEntity : null;
  }
}
