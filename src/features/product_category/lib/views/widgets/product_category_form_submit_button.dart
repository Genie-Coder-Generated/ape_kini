import 'package:product_category/constants/product_category_txt_const.dart';
import 'package:product_category/view_models/edit_product_category_cubit/edit_product_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ProductCategoryFormSubmitButton extends StatelessWidget {
  final String? productCategoryId;

  const ProductCategoryFormSubmitButton(
      {super.key, required this.productCategoryId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditProductCategoryCubit, EditProductCategoryState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditProductCategoryCubit>();

        return AppButton(
          title: productCategoryId == null
              ? ProductCategoryTxtConst.save
              : ProductCategoryTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitProductCategoryForm(
              productCategoryId: productCategoryId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditProductCategoryState state) {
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
