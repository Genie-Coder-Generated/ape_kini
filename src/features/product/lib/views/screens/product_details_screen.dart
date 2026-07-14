import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product/views/widgets/create_product_float_btn.dart';

import 'package:product/views/widgets/product_details_app_bar.dart';

import 'package:product/views/widgets/build_product_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';

class ProductDetailsScreen extends StatelessWidget {
  const ProductDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ProductSelectionCubit>().unSelectProduct(),
      child: Scaffold(
        appBar: const ProductDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildProductDetails(),
        ),
        floatingActionButton: const CreateProductFloatBtn(),
      ),
    );
  }
}
