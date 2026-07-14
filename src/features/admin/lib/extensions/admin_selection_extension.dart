import 'package:admin/domain/entities/admin_entity.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';

extension AdminSelectionExtension on AdminSelectionCubit {
  AdminEntity? get selectedAdmin {
    final state = this.state;
    return state is AdminSelected ? state.adminEntity : null;
  }
}
