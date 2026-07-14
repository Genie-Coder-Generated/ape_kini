import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:referral/assets/mock_data/fake_referral_data.dart';
import 'package:referral/view_models/save_referral_list_cubit/save_referral_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ReferralListSaveRequestForm extends StatelessWidget {
  const ReferralListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveReferralListCubit>()
            .saveReferrals(referrals: fakeReferrals),
      ),
    );
  }
}
