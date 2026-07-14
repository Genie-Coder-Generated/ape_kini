import 'package:inventory/constants/inventory_txt_const.dart';
import 'package:inventory/view_models/edit_inventory_cubit/edit_inventory_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class InventoryFormSubmitButton extends StatelessWidget {
  final String? inventoryId;

  const InventoryFormSubmitButton({super.key, required this.inventoryId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditInventoryCubit, EditInventoryState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditInventoryCubit>();

        return AppButton(
          title: inventoryId == null
              ? InventoryTxtConst.save
              : InventoryTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitInventoryForm(inventoryId: inventoryId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditInventoryState state) {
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
