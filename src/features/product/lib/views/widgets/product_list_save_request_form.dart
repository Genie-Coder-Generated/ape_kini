import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/assets/mock_data/fake_product_data.dart';
import 'package:product/view_models/save_product_list_cubit/save_product_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ProductListSaveRequestForm extends StatelessWidget {
  const ProductListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveProductListCubit>()
            .saveProducts(products: fakeProducts),
      ),
    );
  }
}
