import 'package:cart/constants/cart_txt_const.dart';
import 'package:cart/view_models/edit_cart_cubit/edit_cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class CartFormSubmitButton extends StatelessWidget {
  final String? cartId;

  const CartFormSubmitButton({super.key, required this.cartId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditCartCubit, EditCartState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditCartCubit>();

        return AppButton(
          title: cartId == null ? CartTxtConst.save : CartTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitCartForm(cartId: cartId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditCartState state) {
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
