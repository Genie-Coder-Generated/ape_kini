import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:referral/views/widgets/create_referral_float_btn.dart';

import 'package:referral/views/widgets/referral_app_bar.dart';

import 'package:referral/views/widgets/referral_list_loader.dart';

class ReferralScreen extends StatelessWidget {
  const ReferralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ReferralAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ReferralListLoader(),
      ),
      floatingActionButton: const CreateReferralFloatBtn(),
    );
  }
}
