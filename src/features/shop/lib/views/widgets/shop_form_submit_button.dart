import 'package:shop/constants/shop_txt_const.dart';
import 'package:shop/view_models/edit_shop_cubit/edit_shop_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ShopFormSubmitButton extends StatelessWidget {
  final String? shopId;

  const ShopFormSubmitButton({super.key, required this.shopId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditShopCubit, EditShopState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditShopCubit>();

        return AppButton(
          title: shopId == null ? ShopTxtConst.save : ShopTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitShopForm(shopId: shopId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditShopState state) {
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
