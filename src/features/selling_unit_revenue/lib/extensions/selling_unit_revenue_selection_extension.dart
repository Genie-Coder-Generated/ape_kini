import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_selection_cubit/selling_unit_revenue_selection_cubit.dart';

extension SellingUnitRevenueSelectionExtension
    on SellingUnitRevenueSelectionCubit {
  SellingUnitRevenueEntity? get selectedSellingUnitRevenue {
    final state = this.state;
    return state is SellingUnitRevenueSelected
        ? state.sellingUnitRevenueEntity
        : null;
  }
}
