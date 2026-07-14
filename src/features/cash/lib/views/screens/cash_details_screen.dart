import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:cash/views/widgets/create_cash_float_btn.dart';

import 'package:cash/views/widgets/cash_details_app_bar.dart';

import 'package:cash/views/widgets/build_cash_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cash/view_models/cash_selection_cubit/cash_selection_cubit.dart';

class CashDetailsScreen extends StatelessWidget {
  const CashDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<CashSelectionCubit>().unSelectCash(),
      child: Scaffold(
        appBar: const CashDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildCashDetails(),
        ),
        floatingActionButton: const CreateCashFloatBtn(),
      ),
    );
  }
}
