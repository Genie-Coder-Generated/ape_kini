import 'package:flutter/material.dart';
import 'package:product_category/views/screens/product_category_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_category/view_models/edit_product_category_cubit/edit_product_category_cubit.dart';

class CreateProductCategoryFloatBtn extends StatelessWidget {
  const CreateProductCategoryFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createProductCategoryHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ProductCategoryEditScreen(),
        onWillPop: () => context.read<EditProductCategoryCubit>().clear(),
      ).show(),
    );
  }
}
