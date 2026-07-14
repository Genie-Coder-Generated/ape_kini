import 'package:cart_item/constants/cart_item_txt_const.dart';
import 'package:cart_item/view_models/edit_cart_item_cubit/edit_cart_item_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class CartItemFormSubmitButton extends StatelessWidget {
  final String? cartItemId;

  const CartItemFormSubmitButton({super.key, required this.cartItemId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditCartItemCubit, EditCartItemState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditCartItemCubit>();

        return AppButton(
          title: cartItemId == null
              ? CartItemTxtConst.save
              : CartItemTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitCartItemForm(cartItemId: cartItemId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditCartItemState state) {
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
