import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:admin/assets/mock_data/fake_admin_data.dart';
import 'package:admin/view_models/save_admin_list_cubit/save_admin_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class AdminListSaveRequestForm extends StatelessWidget {
  const AdminListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveAdminListCubit>().saveAdmins(admins: fakeAdmins),
      ),
    );
  }
}
