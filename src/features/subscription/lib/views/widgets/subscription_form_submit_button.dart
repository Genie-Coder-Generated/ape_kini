import 'package:subscription/constants/subscription_txt_const.dart';
import 'package:subscription/view_models/edit_subscription_cubit/edit_subscription_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class SubscriptionFormSubmitButton extends StatelessWidget {
  final String? subscriptionId;

  const SubscriptionFormSubmitButton({super.key, required this.subscriptionId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditSubscriptionCubit, EditSubscriptionState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditSubscriptionCubit>();

        return AppButton(
          title: subscriptionId == null
              ? SubscriptionTxtConst.save
              : SubscriptionTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitSubscriptionForm(subscriptionId: subscriptionId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditSubscriptionState state) {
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
