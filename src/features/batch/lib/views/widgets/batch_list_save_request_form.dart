import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:batch/assets/mock_data/fake_batch_data.dart';
import 'package:batch/view_models/save_batch_list_cubit/save_batch_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class BatchListSaveRequestForm extends StatelessWidget {
  const BatchListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveBatchListCubit>().saveBatchs(batchs: fakeBatchs),
      ),
    );
  }
}
