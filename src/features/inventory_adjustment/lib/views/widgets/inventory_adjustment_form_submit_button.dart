import 'package:inventory_adjustment/constants/inventory_adjustment_txt_const.dart';
import 'package:inventory_adjustment/view_models/edit_inventory_adjustment_cubit/edit_inventory_adjustment_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class InventoryAdjustmentFormSubmitButton extends StatelessWidget {
  final String? inventoryAdjustmentId;

  const InventoryAdjustmentFormSubmitButton(
      {super.key, required this.inventoryAdjustmentId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditInventoryAdjustmentCubit,
        EditInventoryAdjustmentState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditInventoryAdjustmentCubit>();

        return AppButton(
          title: inventoryAdjustmentId == null
              ? InventoryAdjustmentTxtConst.save
              : InventoryAdjustmentTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitInventoryAdjustmentForm(
              inventoryAdjustmentId: inventoryAdjustmentId),
        );
      },
    );
  }

  void _handleListener(
      BuildContext context, EditInventoryAdjustmentState state) {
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
