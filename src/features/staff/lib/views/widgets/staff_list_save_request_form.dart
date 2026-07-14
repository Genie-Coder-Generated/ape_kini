import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:staff/assets/mock_data/fake_staff_data.dart';
import 'package:staff/view_models/save_staff_list_cubit/save_staff_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class StaffListSaveRequestForm extends StatelessWidget {
  const StaffListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveStaffListCubit>().saveStaffs(staffs: fakeStaffs),
      ),
    );
  }
}
