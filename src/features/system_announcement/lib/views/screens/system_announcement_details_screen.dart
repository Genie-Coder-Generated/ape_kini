import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:system_announcement/views/widgets/create_system_announcement_float_btn.dart';

import 'package:system_announcement/views/widgets/system_announcement_details_app_bar.dart';

import 'package:system_announcement/views/widgets/build_system_announcement_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:system_announcement/view_models/system_announcement_selection_cubit/system_announcement_selection_cubit.dart';

class SystemAnnouncementDetailsScreen extends StatelessWidget {
  const SystemAnnouncementDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) => context
          .read<SystemAnnouncementSelectionCubit>()
          .unSelectSystemAnnouncement(),
      child: Scaffold(
        appBar: const SystemAnnouncementDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildSystemAnnouncementDetails(),
        ),
        floatingActionButton: const CreateSystemAnnouncementFloatBtn(),
      ),
    );
  }
}
