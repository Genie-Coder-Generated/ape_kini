import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shift/assets/mock_data/fake_shift_data.dart';
import 'package:shift/view_models/save_shift_list_cubit/save_shift_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ShiftListSaveRequestForm extends StatelessWidget {
  const ShiftListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveShiftListCubit>().saveShifts(shifts: fakeShifts),
      ),
    );
  }
}
