import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product/views/widgets/create_product_float_btn.dart';

import 'package:product/views/widgets/product_app_bar.dart';

import 'package:product/views/widgets/product_list_loader.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ProductAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ProductListLoader(),
      ),
      floatingActionButton: const CreateProductFloatBtn(),
    );
  }
}
