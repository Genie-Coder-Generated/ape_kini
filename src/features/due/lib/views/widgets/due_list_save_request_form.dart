import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/assets/mock_data/fake_due_data.dart';
import 'package:due/view_models/save_due_list_cubit/save_due_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class DueListSaveRequestForm extends StatelessWidget {
  const DueListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveDueListCubit>().saveDues(dues: fakeDues),
      ),
    );
  }
}
