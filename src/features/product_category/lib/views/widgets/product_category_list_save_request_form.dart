import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_category/assets/mock_data/fake_product_category_data.dart';
import 'package:product_category/view_models/save_product_category_list_cubit/save_product_category_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ProductCategoryListSaveRequestForm extends StatelessWidget {
  const ProductCategoryListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveProductCategoryListCubit>()
            .saveProductCategories(productCategories: fakeProductCategories),
      ),
    );
  }
}
