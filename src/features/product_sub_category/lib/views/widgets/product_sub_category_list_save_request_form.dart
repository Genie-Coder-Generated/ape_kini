import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/assets/mock_data/fake_product_sub_category_data.dart';
import 'package:product_sub_category/view_models/save_product_sub_category_list_cubit/save_product_sub_category_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ProductSubCategoryListSaveRequestForm extends StatelessWidget {
  const ProductSubCategoryListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveProductSubCategoryListCubit>()
            .saveProductSubCategories(
                productSubCategories: fakeProductSubCategories),
      ),
    );
  }
}
