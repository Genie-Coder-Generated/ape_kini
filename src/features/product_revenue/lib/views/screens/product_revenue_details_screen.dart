import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product_revenue/views/widgets/create_product_revenue_float_btn.dart';

import 'package:product_revenue/views/widgets/product_revenue_details_app_bar.dart';

import 'package:product_revenue/views/widgets/build_product_revenue_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/view_models/product_revenue_selection_cubit/product_revenue_selection_cubit.dart';

class ProductRevenueDetailsScreen extends StatelessWidget {
  const ProductRevenueDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ProductRevenueSelectionCubit>().unSelectProductRevenue(),
      child: Scaffold(
        appBar: const ProductRevenueDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildProductRevenueDetails(),
        ),
        floatingActionButton: const CreateProductRevenueFloatBtn(),
      ),
    );
  }
}
