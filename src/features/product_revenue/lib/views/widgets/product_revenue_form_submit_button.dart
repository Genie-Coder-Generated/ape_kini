import 'package:product_revenue/constants/product_revenue_txt_const.dart';
import 'package:product_revenue/view_models/edit_product_revenue_cubit/edit_product_revenue_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class ProductRevenueFormSubmitButton extends StatelessWidget {
  final String? productRevenueId;

  const ProductRevenueFormSubmitButton(
      {super.key, required this.productRevenueId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditProductRevenueCubit, EditProductRevenueState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditProductRevenueCubit>();

        return AppButton(
          title: productRevenueId == null
              ? ProductRevenueTxtConst.save
              : ProductRevenueTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitProductRevenueForm(
              productRevenueId: productRevenueId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditProductRevenueState state) {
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
