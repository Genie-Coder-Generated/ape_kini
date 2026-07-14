import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/assets/mock_data/fake_activity_log_data.dart';
import 'package:activity_log/view_models/save_activity_log_list_cubit/save_activity_log_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class ActivityLogListSaveRequestForm extends StatelessWidget {
  const ActivityLogListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveActivityLogListCubit>()
            .saveActivityLogs(activityLogs: fakeActivityLogs),
      ),
    );
  }
}
