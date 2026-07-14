import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:selling_unit_revenue/assets/mock_data/fake_selling_unit_revenue_data.dart';
import 'package:selling_unit_revenue/view_models/save_selling_unit_revenue_list_cubit/save_selling_unit_revenue_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class SellingUnitRevenueListSaveRequestForm extends StatelessWidget {
  const SellingUnitRevenueListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveSellingUnitRevenueListCubit>()
            .saveSellingUnitRevenues(
                sellingUnitRevenues: fakeSellingUnitRevenues),
      ),
    );
  }
}
