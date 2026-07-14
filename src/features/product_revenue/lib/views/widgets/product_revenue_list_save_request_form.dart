import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/assets/mock_data/fake_product_revenue_data.dart';
import 'package:product_revenue/view_models/save_product_revenue_list_cubit/save_product_revenue_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ProductRevenueListSaveRequestForm extends StatelessWidget {
  const ProductRevenueListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveProductRevenueListCubit>()
            .saveProductRevenues(productRevenues: fakeProductRevenues),
      ),
    );
  }
}
