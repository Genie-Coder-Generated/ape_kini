import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/view_models/edit_selling_unit_revenue_cubit/edit_selling_unit_revenue_cubit.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_selection_cubit/selling_unit_revenue_selection_cubit.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_edit_form.dart';

class SellingUnitRevenueEditScreen extends StatelessWidget {
  const SellingUnitRevenueEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SellingUnitRevenueSelectionCubit,
        SellingUnitRevenueSelectionState>(
      builder: (context, state) {
        final SellingUnitRevenueEntity? sellingUnitRevenue =
            _getSelectedSellingUnitRevenue(state);

        return WidgetInitializer<SellingUnitRevenueEntity?>(
          args: sellingUnitRevenue,
          onInit: (entity) =>
              context.read<EditSellingUnitRevenueCubit>().initialize(entity),
          // SellingUnitRevenue Edit Form to Add or Update SellingUnitRevenue Info
          child: SellingUnitRevenueEditForm(
              sellingUnitRevenue: sellingUnitRevenue),
        );
      },
    );
  }

  SellingUnitRevenueEntity? _getSelectedSellingUnitRevenue(
      SellingUnitRevenueSelectionState state) {
    return state is SellingUnitRevenueSelected
        ? state.sellingUnitRevenueEntity
        : null;
  }
}
