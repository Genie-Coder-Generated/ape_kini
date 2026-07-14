import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment/assets/mock_data/fake_payment_data.dart';
import 'package:payment/view_models/save_payment_list_cubit/save_payment_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class PaymentListSaveRequestForm extends StatelessWidget {
  const PaymentListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SavePaymentListCubit>()
            .savePayments(payments: fakePayments),
      ),
    );
  }
}
