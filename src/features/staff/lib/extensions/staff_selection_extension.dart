import 'package:staff/domain/entities/staff_entity.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';

extension StaffSelectionExtension on StaffSelectionCubit {
  StaffEntity? get selectedStaff {
    final state = this.state;
    return state is StaffSelected ? state.staffEntity : null;
  }
}
