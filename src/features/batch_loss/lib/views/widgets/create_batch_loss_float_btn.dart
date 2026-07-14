import 'package:flutter/material.dart';
import 'package:batch_loss/views/screens/batch_loss_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/view_models/edit_batch_loss_cubit/edit_batch_loss_cubit.dart';

class CreateBatchLossFloatBtn extends StatelessWidget {
  const CreateBatchLossFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createBatchLossHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const BatchLossEditScreen(),
        onWillPop: () => context.read<EditBatchLossCubit>().clear(),
      ).show(),
    );
  }
}
