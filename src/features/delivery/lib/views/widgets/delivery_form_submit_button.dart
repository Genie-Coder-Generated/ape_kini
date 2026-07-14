import 'package:delivery/constants/delivery_txt_const.dart';
import 'package:delivery/view_models/edit_delivery_cubit/edit_delivery_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class DeliveryFormSubmitButton extends StatelessWidget {
  final String? deliveryId;

  const DeliveryFormSubmitButton({super.key, required this.deliveryId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditDeliveryCubit, EditDeliveryState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditDeliveryCubit>();

        return AppButton(
          title: deliveryId == null
              ? DeliveryTxtConst.save
              : DeliveryTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitDeliveryForm(deliveryId: deliveryId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditDeliveryState state) {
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
