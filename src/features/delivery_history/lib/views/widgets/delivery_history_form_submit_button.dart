import 'package:delivery_history/constants/delivery_history_txt_const.dart';
import 'package:delivery_history/view_models/edit_delivery_history_cubit/edit_delivery_history_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class DeliveryHistoryFormSubmitButton extends StatelessWidget {
  final String? deliveryHistoryId;

  const DeliveryHistoryFormSubmitButton(
      {super.key, required this.deliveryHistoryId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditDeliveryHistoryCubit, EditDeliveryHistoryState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditDeliveryHistoryCubit>();

        return AppButton(
          title: deliveryHistoryId == null
              ? DeliveryHistoryTxtConst.save
              : DeliveryHistoryTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitDeliveryHistoryForm(
              deliveryHistoryId: deliveryHistoryId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditDeliveryHistoryState state) {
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
