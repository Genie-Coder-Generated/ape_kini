import 'package:product_sub_category/constants/product_sub_category_txt_const.dart';
import 'package:product_sub_category/view_models/edit_product_sub_category_cubit/edit_product_sub_category_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ProductSubCategoryFormSubmitButton extends StatelessWidget {
  final String? productSubCategoryId;

  const ProductSubCategoryFormSubmitButton(
      {super.key, required this.productSubCategoryId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditProductSubCategoryCubit,
        EditProductSubCategoryState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditProductSubCategoryCubit>();

        return AppButton(
          title: productSubCategoryId == null
              ? ProductSubCategoryTxtConst.save
              : ProductSubCategoryTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitProductSubCategoryForm(
              productSubCategoryId: productSubCategoryId),
        );
      },
    );
  }

  void _handleListener(
      BuildContext context, EditProductSubCategoryState state) {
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
