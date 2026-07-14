import 'package:flutter/material.dart';
import 'package:product/views/screens/product_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/view_models/edit_product_cubit/edit_product_cubit.dart';

class CreateProductFloatBtn extends StatelessWidget {
  const CreateProductFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createProductHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ProductEditScreen(),
        onWillPop: () => context.read<EditProductCubit>().clear(),
      ).show(),
    );
  }
}
