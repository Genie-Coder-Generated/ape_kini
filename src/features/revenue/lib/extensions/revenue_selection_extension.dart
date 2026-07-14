import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/view_models/revenue_selection_cubit/revenue_selection_cubit.dart';

extension RevenueSelectionExtension on RevenueSelectionCubit {
  RevenueEntity? get selectedRevenue {
    final state = this.state;
    return state is RevenueSelected ? state.revenueEntity : null;
  }
}
