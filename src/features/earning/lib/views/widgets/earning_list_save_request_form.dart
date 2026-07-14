import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/assets/mock_data/fake_earning_data.dart';
import 'package:earning/view_models/save_earning_list_cubit/save_earning_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class EarningListSaveRequestForm extends StatelessWidget {
  const EarningListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveEarningListCubit>()
            .saveEarnings(earnings: fakeEarnings),
      ),
    );
  }
}
