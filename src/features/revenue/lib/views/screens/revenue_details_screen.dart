import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:revenue/views/widgets/create_revenue_float_btn.dart';

import 'package:revenue/views/widgets/revenue_details_app_bar.dart';

import 'package:revenue/views/widgets/build_revenue_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/view_models/revenue_selection_cubit/revenue_selection_cubit.dart';

class RevenueDetailsScreen extends StatelessWidget {
  const RevenueDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<RevenueSelectionCubit>().unSelectRevenue(),
      child: Scaffold(
        appBar: const RevenueDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildRevenueDetails(),
        ),
        floatingActionButton: const CreateRevenueFloatBtn(),
      ),
    );
  }
}
