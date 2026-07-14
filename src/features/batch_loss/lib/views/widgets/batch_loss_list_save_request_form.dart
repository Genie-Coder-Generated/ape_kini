import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch_loss/assets/mock_data/fake_batch_loss_data.dart';
import 'package:batch_loss/view_models/save_batch_loss_list_cubit/save_batch_loss_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class BatchLossListSaveRequestForm extends StatelessWidget {
  const BatchLossListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveBatchLossListCubit>()
            .saveBatchLosss(batchLosss: fakeBatchLosss),
      ),
    );
  }
}
