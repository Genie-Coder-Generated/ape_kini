import 'package:unit/domain/entities/unit_entity.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';

extension UnitSelectionExtension on UnitSelectionCubit {
  UnitEntity? get selectedUnit {
    final state = this.state;
    return state is UnitSelected ? state.unitEntity : null;
  }
}
