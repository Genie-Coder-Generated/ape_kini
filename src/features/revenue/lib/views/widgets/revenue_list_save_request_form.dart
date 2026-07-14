import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:revenue/assets/mock_data/fake_revenue_data.dart';
import 'package:revenue/view_models/save_revenue_list_cubit/save_revenue_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class RevenueListSaveRequestForm extends StatelessWidget {
  const RevenueListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveRevenueListCubit>()
            .saveRevenues(revenues: fakeRevenues),
      ),
    );
  }
}
