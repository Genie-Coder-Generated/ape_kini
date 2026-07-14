import 'package:flutter/material.dart';
import 'package:customer/views/screens/customer_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:customer/view_models/edit_customer_cubit/edit_customer_cubit.dart';

class CreateCustomerFloatBtn extends StatelessWidget {
  const CreateCustomerFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createCustomerHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const CustomerEditScreen(),
        onWillPop: () => context.read<EditCustomerCubit>().clear(),
      ).show(),
    );
  }
}
