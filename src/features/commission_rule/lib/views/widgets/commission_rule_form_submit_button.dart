import 'package:commission_rule/constants/commission_rule_txt_const.dart';
import 'package:commission_rule/view_models/edit_commission_rule_cubit/edit_commission_rule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class CommissionRuleFormSubmitButton extends StatelessWidget {
  final String? commissionRuleId;

  const CommissionRuleFormSubmitButton(
      {super.key, required this.commissionRuleId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditCommissionRuleCubit, EditCommissionRuleState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditCommissionRuleCubit>();

        return AppButton(
          title: commissionRuleId == null
              ? CommissionRuleTxtConst.save
              : CommissionRuleTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitCommissionRuleForm(
              commissionRuleId: commissionRuleId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditCommissionRuleState state) {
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
