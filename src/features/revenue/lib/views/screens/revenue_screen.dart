import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:revenue/views/widgets/create_revenue_float_btn.dart';

import 'package:revenue/views/widgets/revenue_app_bar.dart';

import 'package:revenue/views/widgets/revenue_list_loader.dart';

class RevenueScreen extends StatelessWidget {
  const RevenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const RevenueAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const RevenueListLoader(),
      ),
      floatingActionButton: const CreateRevenueFloatBtn(),
    );
  }
}
