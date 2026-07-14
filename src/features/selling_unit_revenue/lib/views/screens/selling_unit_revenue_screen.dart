import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:selling_unit_revenue/views/widgets/create_selling_unit_revenue_float_btn.dart';

import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_app_bar.dart';

import 'package:selling_unit_revenue/views/widgets/selling_unit_revenue_list_loader.dart';

class SellingUnitRevenueScreen extends StatelessWidget {
  const SellingUnitRevenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SellingUnitRevenueAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const SellingUnitRevenueListLoader(),
      ),
      floatingActionButton: const CreateSellingUnitRevenueFloatBtn(),
    );
  }
}
