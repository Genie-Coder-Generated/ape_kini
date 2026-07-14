import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:selling_unit_revenue/views/widgets/create_selling_unit_revenue_float_btn.dart';

import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_details_app_bar.dart';

import 'package:selling_unit_revenue/views/widgets/build_selling_unit_revenue_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_selection_cubit/selling_unit_revenue_selection_cubit.dart';

class SellingUnitRevenueDetailsScreen extends StatelessWidget {
  const SellingUnitRevenueDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<SellingUnitRevenueSelectionCubit>()
          .unSelectSellingUnitRevenue(),
      child: Scaffold(
        appBar: const SellingUnitRevenueDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildSellingUnitRevenueDetails(),
        ),
        floatingActionButton: const CreateSellingUnitRevenueFloatBtn(),
      ),
    );
  }
}
