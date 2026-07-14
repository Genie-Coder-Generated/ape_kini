import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/assets/mock_data/fake_system_announcement_data.dart';
import 'package:system_announcement/view_models/save_system_announcement_list_cubit/save_system_announcement_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class SystemAnnouncementListSaveRequestForm extends StatelessWidget {
  const SystemAnnouncementListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveSystemAnnouncementListCubit>()
            .saveSystemAnnouncements(
                systemAnnouncements: fakeSystemAnnouncements),
      ),
    );
  }
}
