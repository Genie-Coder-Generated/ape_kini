import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:withdrawal_request/views/widgets/create_withdrawal_request_float_btn.dart';

import 'package:withdrawal_request/views/widgets/withdrawal_request_app_bar.dart';

import 'package:withdrawal_request/views/widgets/withdrawal_request_list_loader.dart';

class WithdrawalRequestScreen extends StatelessWidget {
  const WithdrawalRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const WithdrawalRequestAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const WithdrawalRequestListLoader(),
      ),
      floatingActionButton: const CreateWithdrawalRequestFloatBtn(),
    );
  }
}
