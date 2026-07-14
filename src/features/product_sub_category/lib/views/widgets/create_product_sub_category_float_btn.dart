import 'package:flutter/material.dart';
import 'package:product_sub_category/views/screens/product_sub_category_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/view_models/edit_product_sub_category_cubit/edit_product_sub_category_cubit.dart';

class CreateProductSubCategoryFloatBtn extends StatelessWidget {
  const CreateProductSubCategoryFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createProductSubCategoryHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ProductSubCategoryEditScreen(),
        onWillPop: () => context.read<EditProductSubCategoryCubit>().clear(),
      ).show(),
    );
  }
}
