import 'package:flutter/material.dart';
import 'package:referral/views/screens/referral_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/view_models/edit_referral_cubit/edit_referral_cubit.dart';

class CreateReferralFloatBtn extends StatelessWidget {
  const CreateReferralFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createReferralHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ReferralEditScreen(),
        onWillPop: () => context.read<EditReferralCubit>().clear(),
      ).show(),
    );
  }
}
