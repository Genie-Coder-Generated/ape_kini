import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/view_models/issue_selection_cubit/issue_selection_cubit.dart';
import 'package:issue/view_models/edit_issue_cubit/edit_issue_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:issue/constants/issue_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'issue_image_picker.dart';

class BuildIssueDetails extends StatelessWidget {
  const BuildIssueDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IssueSelectionCubit, IssueSelectionState>(
      builder: (context, state) {
        if (state is IssueSelected) {
          final IssueEntity issue = state.issueEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Issue ScreenshotUrl -------
              if (issue.screenshotUrl == null)
                IssueImagePicker(imgUrl: issue.screenshotUrl),
              if (issue.screenshotUrl != null)
                AppCircleAvatar(imageSource: issue.screenshotUrl, radius: 100),

              // ----- Issue ResolvedAt Date Time Picker -------
              // ---- todo! make IssueDatePicker widget
              AppDatePicker(
                cubit: context.read<EditIssueCubit>().resolvedAtFieldCubit,
                labelText: 'Select Resolved At',
                placeholderText: 'Tap to pick Resolved At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No issue selected.');
        }
      },
    );
  }
}
