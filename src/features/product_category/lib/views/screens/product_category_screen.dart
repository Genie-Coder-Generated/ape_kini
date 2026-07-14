import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product_category/views/widgets/create_product_category_float_btn.dart';

import 'package:product_category/views/widgets/product_category_app_bar.dart';

import 'package:product_category/views/widgets/product_category_list_loader.dart';

class ProductCategoryScreen extends StatelessWidget {
  const ProductCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ProductCategoryAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ProductCategoryListLoader(),
      ),
      floatingActionButton: const CreateProductCategoryFloatBtn(),
    );
  }
}
