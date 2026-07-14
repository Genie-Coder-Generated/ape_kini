import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product_sub_category/views/widgets/create_product_sub_category_float_btn.dart';

import 'package:product_sub_category/views/widgets/product_sub_category_details_app_bar.dart';

import 'package:product_sub_category/views/widgets/build_product_sub_category_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/view_models/product_sub_category_selection_cubit/product_sub_category_selection_cubit.dart';

class ProductSubCategoryDetailsScreen extends StatelessWidget {
  const ProductSubCategoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<ProductSubCategorySelectionCubit>()
          .unSelectProductSubCategory(),
      child: Scaffold(
        appBar: const ProductSubCategoryDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildProductSubCategoryDetails(),
        ),
        floatingActionButton: const CreateProductSubCategoryFloatBtn(),
      ),
    );
  }
}
