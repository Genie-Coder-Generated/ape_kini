import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';

extension EarningSelectionExtension on EarningSelectionCubit {
  EarningEntity? get selectedEarning {
    final state = this.state;
    return state is EarningSelected ? state.earningEntity : null;
  }
}
