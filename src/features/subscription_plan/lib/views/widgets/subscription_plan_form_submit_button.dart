import 'package:subscription_plan/constants/subscription_plan_txt_const.dart';
import 'package:subscription_plan/view_models/edit_subscription_plan_cubit/edit_subscription_plan_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class SubscriptionPlanFormSubmitButton extends StatelessWidget {
  final String? subscriptionPlanId;

  const SubscriptionPlanFormSubmitButton(
      {super.key, required this.subscriptionPlanId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditSubscriptionPlanCubit, EditSubscriptionPlanState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditSubscriptionPlanCubit>();

        return AppButton(
          title: subscriptionPlanId == null
              ? SubscriptionPlanTxtConst.save
              : SubscriptionPlanTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitSubscriptionPlanForm(
              subscriptionPlanId: subscriptionPlanId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditSubscriptionPlanState state) {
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
