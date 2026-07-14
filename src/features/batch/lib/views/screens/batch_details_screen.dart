import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:batch/views/widgets/create_batch_float_btn.dart';

import 'package:batch/views/widgets/batch_details_app_bar.dart';

import 'package:batch/views/widgets/build_batch_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/view_models/batch_selection_cubit/batch_selection_cubit.dart';

class BatchDetailsScreen extends StatelessWidget {
  const BatchDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<BatchSelectionCubit>().unSelectBatch(),
      child: Scaffold(
        appBar: const BatchDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildBatchDetails(),
        ),
        floatingActionButton: const CreateBatchFloatBtn(),
      ),
    );
  }
}
