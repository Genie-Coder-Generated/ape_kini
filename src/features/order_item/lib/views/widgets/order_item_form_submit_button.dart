import 'package:order_item/constants/order_item_txt_const.dart';
import 'package:order_item/view_models/edit_order_item_cubit/edit_order_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class OrderItemFormSubmitButton extends StatelessWidget {
  final String? orderItemId;

  const OrderItemFormSubmitButton({super.key, required this.orderItemId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditOrderItemCubit, EditOrderItemState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditOrderItemCubit>();

        return AppButton(
          title: orderItemId == null
              ? OrderItemTxtConst.save
              : OrderItemTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitOrderItemForm(orderItemId: orderItemId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditOrderItemState state) {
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
