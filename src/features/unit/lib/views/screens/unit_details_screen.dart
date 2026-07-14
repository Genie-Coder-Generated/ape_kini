import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:unit/views/widgets/create_unit_float_btn.dart';

import 'package:unit/views/widgets/unit_details_app_bar.dart';

import 'package:unit/views/widgets/build_unit_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:unit/view_models/unit_selection_cubit/unit_selection_cubit.dart';

class UnitDetailsScreen extends StatelessWidget {
  const UnitDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<UnitSelectionCubit>().unSelectUnit(),
      child: Scaffold(
        appBar: const UnitDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildUnitDetails(),
        ),
        floatingActionButton: const CreateUnitFloatBtn(),
      ),
    );
  }
}
