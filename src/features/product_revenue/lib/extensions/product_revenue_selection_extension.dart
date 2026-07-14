import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/view_models/product_revenue_selection_cubit/product_revenue_selection_cubit.dart';

extension ProductRevenueSelectionExtension on ProductRevenueSelectionCubit {
  ProductRevenueEntity? get selectedProductRevenue {
    final state = this.state;
    return state is ProductRevenueSelected ? state.productRevenueEntity : null;
  }
}
