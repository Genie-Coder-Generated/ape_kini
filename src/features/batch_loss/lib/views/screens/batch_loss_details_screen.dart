import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:batch_loss/views/widgets/create_batch_loss_float_btn.dart';

import 'package:batch_loss/views/widgets/batch_loss_details_app_bar.dart';

import 'package:batch_loss/views/widgets/build_batch_loss_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/view_models/batch_loss_selection_cubit/batch_loss_selection_cubit.dart';

class BatchLossDetailsScreen extends StatelessWidget {
  const BatchLossDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<BatchLossSelectionCubit>().unSelectBatchLoss(),
      child: Scaffold(
        appBar: const BatchLossDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildBatchLossDetails(),
        ),
        floatingActionButton: const CreateBatchLossFloatBtn(),
      ),
    );
  }
}
