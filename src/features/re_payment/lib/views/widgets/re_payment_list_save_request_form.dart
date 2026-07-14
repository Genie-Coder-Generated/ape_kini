import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:re_payment/assets/mock_data/fake_re_payment_data.dart';
import 'package:re_payment/view_models/save_re_payment_list_cubit/save_re_payment_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class RePaymentListSaveRequestForm extends StatelessWidget {
  const RePaymentListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveRePaymentListCubit>()
            .saveRePayments(rePayments: fakeRePayments),
      ),
    );
  }
}
