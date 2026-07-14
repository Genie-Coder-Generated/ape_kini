import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/view_models/edit_product_revenue_cubit/edit_product_revenue_cubit.dart';
import 'package:product_revenue/view_models/product_revenue_selection_cubit/product_revenue_selection_cubit.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/views/widgets/product_revenue_edit_form.dart';

class ProductRevenueEditScreen extends StatelessWidget {
  const ProductRevenueEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductRevenueSelectionCubit,
        ProductRevenueSelectionState>(
      builder: (context, state) {
        final ProductRevenueEntity? productRevenue =
            _getSelectedProductRevenue(state);

        return WidgetInitializer<ProductRevenueEntity?>(
          args: productRevenue,
          onInit: (entity) =>
              context.read<EditProductRevenueCubit>().initialize(entity),
          // ProductRevenue Edit Form to Add or Update ProductRevenue Info
          child: ProductRevenueEditForm(productRevenue: productRevenue),
        );
      },
    );
  }

  ProductRevenueEntity? _getSelectedProductRevenue(
      ProductRevenueSelectionState state) {
    return state is ProductRevenueSelected ? state.productRevenueEntity : null;
  }
}
