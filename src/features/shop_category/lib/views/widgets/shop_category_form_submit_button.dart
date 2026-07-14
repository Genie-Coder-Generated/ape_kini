import 'package:shop_category/constants/shop_category_txt_const.dart';
import 'package:shop_category/view_models/edit_shop_category_cubit/edit_shop_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ShopCategoryFormSubmitButton extends StatelessWidget {
  final String? shopCategoryId;

  const ShopCategoryFormSubmitButton({super.key, required this.shopCategoryId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditShopCategoryCubit, EditShopCategoryState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditShopCategoryCubit>();

        return AppButton(
          title: shopCategoryId == null
              ? ShopCategoryTxtConst.save
              : ShopCategoryTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () =>
              cubit.submitShopCategoryForm(shopCategoryId: shopCategoryId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditShopCategoryState state) {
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
