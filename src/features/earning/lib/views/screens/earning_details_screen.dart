import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:earning/views/widgets/create_earning_float_btn.dart';

import 'package:earning/views/widgets/earning_details_app_bar.dart';

import 'package:earning/views/widgets/build_earning_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';

class EarningDetailsScreen extends StatelessWidget {
  const EarningDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<EarningSelectionCubit>().unSelectEarning(),
      child: Scaffold(
        appBar: const EarningDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildEarningDetails(),
        ),
        floatingActionButton: const CreateEarningFloatBtn(),
      ),
    );
  }
}
