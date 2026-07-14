import 'package:flutter/material.dart';
import 'package:issue/constants/issue_txt_const.dart';
import 'issue_text_field.dart';
import 'issue_form_submit_button.dart';
import 'package:issue/domain/entities/issue_entity.dart';
import 'package:issue/view_models/edit_issue_cubit/edit_issue_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:issue/views/widgets/issue_image_picker.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class IssueEditForm extends StatelessWidget {
  const IssueEditForm({super.key, this.issue});

  final IssueEntity? issue;

  @override
  Widget build(BuildContext context) {
    final editIssueCubit = context.read<EditIssueCubit>();
    final formKey = editIssueCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditIssueCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editIssueCubit.state.isUpdate || issue?.id != null
                  ? IssueTxtConst.updateIssue
                  : IssueTxtConst.newIssue,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Issue Screenshot Url Picker -------
            IssueImagePicker(
              imgUrl: issue?.screenshotUrl,
              onChanged: context
                  .read<EditIssueCubit>()
                  .screenshotUrlFieldCubit
                  .selectImage,
            ),

            // ----- Issue Resolved At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditIssueCubit>().resolvedAtFieldCubit,
              labelText: 'Select Resolved At',
              placeholderText: 'Tap to pick Resolved At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Issue Reporter ID input Field -------
            IssueTextField(
              labelText: IssueTxtConst.issueReporterId,
              hintText: IssueTxtConst.enterIssueReporterId,
              fieldCubit: editIssueCubit.reporterIdFieldCubit,
            ),

            // ----- Issue Reporter Name input Field -------
            IssueTextField(
              labelText: IssueTxtConst.issueReporterName,
              hintText: IssueTxtConst.enterIssueReporterName,
              fieldCubit: editIssueCubit.reporterNameFieldCubit,
            ),

            // ----- Issue Reporter Img Url input Field -------
            IssueTextField(
              labelText: IssueTxtConst.issueReporterImgUrl,
              hintText: IssueTxtConst.enterIssueReporterImgUrl,
              fieldCubit: editIssueCubit.reporterImgUrlFieldCubit,
            ),

            // ----- Issue Assigned To ID input Field -------
            IssueTextField(
              labelText: IssueTxtConst.issueAssignedToId,
              hintText: IssueTxtConst.enterIssueAssignedToId,
              fieldCubit: editIssueCubit.assignedToIdFieldCubit,
            ),

            // ----- Issue Assigned To Name input Field -------
            IssueTextField(
              labelText: IssueTxtConst.issueAssignedToName,
              hintText: IssueTxtConst.enterIssueAssignedToName,
              fieldCubit: editIssueCubit.assignedToNameFieldCubit,
            ),

            // ----- Issue Description input Field -------
            IssueTextField(
              labelText: IssueTxtConst.issueDescription,
              hintText: IssueTxtConst.enterIssueDescription,
              fieldCubit: editIssueCubit.descriptionFieldCubit,
            ),

            const SizedBox(height: 8),

            IssueFormSubmitButton(issueId: issue?.id),
          ],
        ),
      ),
    );
  }
}
