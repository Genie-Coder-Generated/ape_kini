import 'package:revenue/constants/revenue_txt_const.dart';
import 'package:revenue/view_models/edit_revenue_cubit/edit_revenue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class RevenueFormSubmitButton extends StatelessWidget {
  final String? revenueId;

  const RevenueFormSubmitButton({super.key, required this.revenueId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditRevenueCubit, EditRevenueState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditRevenueCubit>();

        return AppButton(
          title:
              revenueId == null ? RevenueTxtConst.save : RevenueTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitRevenueForm(revenueId: revenueId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditRevenueState state) {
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
