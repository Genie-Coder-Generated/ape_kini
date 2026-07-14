import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product_sub_category/views/widgets/create_product_sub_category_float_btn.dart';

import 'package:product_sub_category/views/widgets/product_sub_category_app_bar.dart';

import 'package:product_sub_category/views/widgets/product_sub_category_list_loader.dart';

class ProductSubCategoryScreen extends StatelessWidget {
  const ProductSubCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ProductSubCategoryAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ProductSubCategoryListLoader(),
      ),
      floatingActionButton: const CreateProductSubCategoryFloatBtn(),
    );
  }
}
