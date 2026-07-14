import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product_category/views/widgets/create_product_category_float_btn.dart';

import 'package:product_category/views/widgets/product_category_details_app_bar.dart';

import 'package:product_category/views/widgets/build_product_category_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';

class ProductCategoryDetailsScreen extends StatelessWidget {
  const ProductCategoryDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<ProductCategorySelectionCubit>()
          .unSelectProductCategory(),
      child: Scaffold(
        appBar: const ProductCategoryDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildProductCategoryDetails(),
        ),
        floatingActionButton: const CreateProductCategoryFloatBtn(),
      ),
    );
  }
}
