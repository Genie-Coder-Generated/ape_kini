import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:cash/views/widgets/create_cash_float_btn.dart';

import 'package:cash/views/widgets/cash_app_bar.dart';

import 'package:cash/views/widgets/cash_list_loader.dart';

class CashScreen extends StatelessWidget {
  const CashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CashAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const CashListLoader(),
      ),
      floatingActionButton: const CreateCashFloatBtn(),
    );
  }
}
