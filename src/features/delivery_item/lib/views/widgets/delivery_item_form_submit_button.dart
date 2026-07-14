import 'package:delivery_item/constants/delivery_item_txt_const.dart';
import 'package:delivery_item/view_models/edit_delivery_item_cubit/edit_delivery_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class DeliveryItemFormSubmitButton extends StatelessWidget {
  final String? deliveryItemId;

  const DeliveryItemFormSubmitButton({super.key, required this.deliveryItemId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditDeliveryItemCubit, EditDeliveryItemState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditDeliveryItemCubit>();

        return AppButton(
          title: deliveryItemId == null
              ? DeliveryItemTxtConst.save
              : DeliveryItemTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitDeliveryItemForm(deliveryItemId: deliveryItemId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditDeliveryItemState state) {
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
