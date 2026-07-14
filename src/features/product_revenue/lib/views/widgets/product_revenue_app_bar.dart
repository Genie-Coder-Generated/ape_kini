import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/constants/product_revenue_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:product_revenue/views/widgets/product_revenue_search_field.dart';

import 'product_revenue_app_bar_action_list.dart';

class ProductRevenueAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ProductRevenueAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ProductRevenueTxtConst.productRevenues,
      actions: productRevenueAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: ProductRevenueSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
