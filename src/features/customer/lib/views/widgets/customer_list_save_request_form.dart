import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/assets/mock_data/fake_customer_data.dart';
import 'package:customer/view_models/save_customer_list_cubit/save_customer_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class CustomerListSaveRequestForm extends StatelessWidget {
  const CustomerListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveCustomerListCubit>()
            .saveCustomers(customers: fakeCustomers),
      ),
    );
  }
}
