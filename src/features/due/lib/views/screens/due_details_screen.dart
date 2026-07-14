import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:due/views/widgets/create_due_float_btn.dart';

import 'package:due/views/widgets/due_details_app_bar.dart';

import 'package:due/views/widgets/build_due_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/view_models/due_selection_cubit/due_selection_cubit.dart';

class DueDetailsScreen extends StatelessWidget {
  const DueDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<DueSelectionCubit>().unSelectDue(),
      child: Scaffold(
        appBar: const DueDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildDueDetails(),
        ),
        floatingActionButton: const CreateDueFloatBtn(),
      ),
    );
  }
}
