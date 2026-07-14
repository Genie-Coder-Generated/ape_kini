import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:customer/views/widgets/create_customer_float_btn.dart';

import 'package:customer/views/widgets/customer_details_app_bar.dart';

import 'package:customer/views/widgets/build_customer_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';

class CustomerDetailsScreen extends StatelessWidget {
  const CustomerDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<CustomerSelectionCubit>().unSelectCustomer(),
      child: Scaffold(
        appBar: const CustomerDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildCustomerDetails(),
        ),
        floatingActionButton: const CreateCustomerFloatBtn(),
      ),
    );
  }
}
