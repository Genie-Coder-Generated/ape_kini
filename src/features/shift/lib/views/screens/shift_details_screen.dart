import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shift/views/widgets/create_shift_float_btn.dart';

import 'package:shift/views/widgets/shift_details_app_bar.dart';

import 'package:shift/views/widgets/build_shift_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/view_models/shift_selection_cubit/shift_selection_cubit.dart';

class ShiftDetailsScreen extends StatelessWidget {
  const ShiftDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ShiftSelectionCubit>().unSelectShift(),
      child: Scaffold(
        appBar: const ShiftDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildShiftDetails(),
        ),
        floatingActionButton: const CreateShiftFloatBtn(),
      ),
    );
  }
}
