import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:activity_log/views/widgets/create_activity_log_float_btn.dart';

import 'package:activity_log/views/widgets/activity_log_details_app_bar.dart';

import 'package:activity_log/views/widgets/build_activity_log_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';

class ActivityLogDetailsScreen extends StatelessWidget {
  const ActivityLogDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<ActivityLogSelectionCubit>().unSelectActivityLog(),
      child: Scaffold(
        appBar: const ActivityLogDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildActivityLogDetails(),
        ),
        floatingActionButton: const CreateActivityLogFloatBtn(),
      ),
    );
  }
}
