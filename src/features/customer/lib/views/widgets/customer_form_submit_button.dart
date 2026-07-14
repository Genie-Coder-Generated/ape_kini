import 'package:customer/constants/customer_txt_const.dart';
import 'package:customer/view_models/edit_customer_cubit/edit_customer_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class CustomerFormSubmitButton extends StatelessWidget {
  final String? customerId;

  const CustomerFormSubmitButton({super.key, required this.customerId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditCustomerCubit, EditCustomerState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditCustomerCubit>();

        return AppButton(
          title: customerId == null
              ? CustomerTxtConst.save
              : CustomerTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitCustomerForm(customerId: customerId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditCustomerState state) {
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
