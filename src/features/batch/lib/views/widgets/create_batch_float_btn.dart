import 'package:flutter/material.dart';
import 'package:batch/views/screens/batch_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/view_models/edit_batch_cubit/edit_batch_cubit.dart';

class CreateBatchFloatBtn extends StatelessWidget {
  const CreateBatchFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createBatchHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const BatchEditScreen(),
        onWillPop: () => context.read<EditBatchCubit>().clear(),
      ).show(),
    );
  }
}
