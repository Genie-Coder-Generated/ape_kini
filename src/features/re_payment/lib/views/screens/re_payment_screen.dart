import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:re_payment/views/widgets/create_re_payment_float_btn.dart';

import 'package:re_payment/views/widgets/re_payment_app_bar.dart';

import 'package:re_payment/views/widgets/re_payment_list_loader.dart';

class RePaymentScreen extends StatelessWidget {
  const RePaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const RePaymentListLoader(),
      ),
      floatingActionButton: const CreateRePaymentFloatBtn(),
    );
  }
}
