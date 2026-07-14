import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/view_models/cash_selection_cubit/cash_selection_cubit.dart';

extension CashSelectionExtension on CashSelectionCubit {
  CashEntity? get selectedCash {
    final state = this.state;
    return state is CashSelected ? state.cashEntity : null;
  }
}
