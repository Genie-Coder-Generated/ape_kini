import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:product_revenue/views/widgets/create_product_revenue_float_btn.dart';

import 'package:product_revenue/views/widgets/product_revenue_app_bar.dart';

import 'package:product_revenue/views/widgets/product_revenue_list_loader.dart';

class ProductRevenueScreen extends StatelessWidget {
  const ProductRevenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ProductRevenueAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ProductRevenueListLoader(),
      ),
      floatingActionButton: const CreateProductRevenueFloatBtn(),
    );
  }
}
