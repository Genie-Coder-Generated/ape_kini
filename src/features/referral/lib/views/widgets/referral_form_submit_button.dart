import 'package:referral/constants/referral_txt_const.dart';
import 'package:referral/view_models/edit_referral_cubit/edit_referral_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ReferralFormSubmitButton extends StatelessWidget {
  final String? referralId;

  const ReferralFormSubmitButton({super.key, required this.referralId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditReferralCubit, EditReferralState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditReferralCubit>();

        return AppButton(
          title: referralId == null
              ? ReferralTxtConst.save
              : ReferralTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitReferralForm(referralId: referralId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditReferralState state) {
    if (state.formStatus is SubmissionSuccess) {
      Navigator.pop(context); // Close bottom sheet
    } else if (state.formStatus is SubmissionFailed) {
      final error = (state.formStatus as SubmissionFailed).message;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}
