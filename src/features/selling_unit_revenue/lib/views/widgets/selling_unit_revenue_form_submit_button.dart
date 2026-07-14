import 'package:selling_unit_revenue/constants/selling_unit_revenue_txt_const.dart';
import 'package:selling_unit_revenue/view_models/edit_selling_unit_revenue_cubit/edit_selling_unit_revenue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class SellingUnitRevenueFormSubmitButton extends StatelessWidget {
  final String? sellingUnitRevenueId;

  const SellingUnitRevenueFormSubmitButton(
      {super.key, required this.sellingUnitRevenueId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditSellingUnitRevenueCubit,
        EditSellingUnitRevenueState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditSellingUnitRevenueCubit>();

        return AppButton(
          title: sellingUnitRevenueId == null
              ? SellingUnitRevenueTxtConst.save
              : SellingUnitRevenueTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitSellingUnitRevenueForm(
              sellingUnitRevenueId: sellingUnitRevenueId),
        );
      },
    );
  }

  void _handleListener(
      BuildContext context, EditSellingUnitRevenueState state) {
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
