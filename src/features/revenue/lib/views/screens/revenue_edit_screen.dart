import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/view_models/edit_revenue_cubit/edit_revenue_cubit.dart';
import 'package:revenue/view_models/revenue_selection_cubit/revenue_selection_cubit.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/views/widgets/revenue_edit_form.dart';

class RevenueEditScreen extends StatelessWidget {
  const RevenueEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RevenueSelectionCubit, RevenueSelectionState>(
      builder: (context, state) {
        final RevenueEntity? revenue = _getSelectedRevenue(state);

        return WidgetInitializer<RevenueEntity?>(
          args: revenue,
          onInit: (entity) =>
              context.read<EditRevenueCubit>().initialize(entity),
          // Revenue Edit Form to Add or Update Revenue Info
          child: RevenueEditForm(revenue: revenue),
        );
      },
    );
  }

  RevenueEntity? _getSelectedRevenue(RevenueSelectionState state) {
    return state is RevenueSelected ? state.revenueEntity : null;
  }
}
