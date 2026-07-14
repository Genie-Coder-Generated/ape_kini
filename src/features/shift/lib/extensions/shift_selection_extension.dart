import 'package:shift/domain/entities/shift_entity.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';

extension ShiftSelectionExtension on ShiftSelectionCubit {
  ShiftEntity? get selectedShift {
    final state = this.state;
    return state is ShiftSelected ? state.shiftEntity : null;
  }
}
