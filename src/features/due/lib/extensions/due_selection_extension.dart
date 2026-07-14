import 'package:due/domain/entities/due_entity.dart';
import 'package:due/view_models/due_selection_cubit/due_selection_cubit.dart';

extension DueSelectionExtension on DueSelectionCubit {
  DueEntity? get selectedDue {
    final state = this.state;
    return state is DueSelected ? state.dueEntity : null;
  }
}
