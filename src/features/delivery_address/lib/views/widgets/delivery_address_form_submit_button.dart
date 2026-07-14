import 'package:delivery_address/constants/delivery_address_txt_const.dart';
import 'package:delivery_address/view_models/edit_delivery_address_cubit/edit_delivery_address_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class DeliveryAddressFormSubmitButton extends StatelessWidget {
  final String? deliveryAddressId;

  const DeliveryAddressFormSubmitButton(
      {super.key, required this.deliveryAddressId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditDeliveryAddressCubit, EditDeliveryAddressState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditDeliveryAddressCubit>();

        return AppButton(
          title: deliveryAddressId == null
              ? DeliveryAddressTxtConst.save
              : DeliveryAddressTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitDeliveryAddressForm(
              deliveryAddressId: deliveryAddressId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditDeliveryAddressState state) {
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
