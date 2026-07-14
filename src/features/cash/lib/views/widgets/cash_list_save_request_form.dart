import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/assets/mock_data/fake_cash_data.dart';
import 'package:cash/view_models/save_cash_list_cubit/save_cash_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class CashListSaveRequestForm extends StatelessWidget {
  const CashListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveCashListCubit>().saveCashs(cashs: fakeCashs),
      ),
    );
  }
}
