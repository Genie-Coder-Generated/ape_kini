import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:payment_ref/assets/mock_data/fake_payment_ref_data.dart';
import 'package:payment_ref/view_models/save_payment_ref_list_cubit/save_payment_ref_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class PaymentRefListSaveRequestForm extends StatelessWidget {
  const PaymentRefListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SavePaymentRefListCubit>()
            .savePaymentRefs(paymentRefs: fakePaymentRefs),
      ),
    );
  }
}
