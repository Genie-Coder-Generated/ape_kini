import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:earning/views/widgets/create_earning_float_btn.dart';

import 'package:earning/views/widgets/earning_app_bar.dart';

import 'package:earning/views/widgets/earning_list_loader.dart';

class EarningScreen extends StatelessWidget {
  const EarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const EarningAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const EarningListLoader(),
      ),
      floatingActionButton: const CreateEarningFloatBtn(),
    );
  }
}
