import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:referral/views/widgets/create_referral_float_btn.dart';

import 'package:referral/views/widgets/referral_details_app_bar.dart';

import 'package:referral/views/widgets/build_referral_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/view_models/referral_selection_cubit/referral_selection_cubit.dart';

class ReferralDetailsScreen extends StatelessWidget {
  const ReferralDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ReferralSelectionCubit>().unSelectReferral(),
      child: Scaffold(
        appBar: const ReferralDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildReferralDetails(),
        ),
        floatingActionButton: const CreateReferralFloatBtn(),
      ),
    );
  }
}
