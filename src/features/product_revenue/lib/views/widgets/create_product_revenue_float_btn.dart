import 'package:flutter/material.dart';
import 'package:product_revenue/views/screens/product_revenue_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/view_models/edit_product_revenue_cubit/edit_product_revenue_cubit.dart';

class CreateProductRevenueFloatBtn extends StatelessWidget {
  const CreateProductRevenueFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createProductRevenueHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ProductRevenueEditScreen(),
        onWillPop: () => context.read<EditProductRevenueCubit>().clear(),
      ).show(),
    );
  }
}
