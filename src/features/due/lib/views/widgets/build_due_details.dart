import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:due/domain/entities/due_entity.dart';
import 'package:due/view_models/due_selection_cubit/due_selection_cubit.dart';
import 'package:due/view_models/edit_due_cubit/edit_due_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:due/constants/due_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'due_image_picker.dart';

class BuildDueDetails extends StatelessWidget {
  const BuildDueDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DueSelectionCubit, DueSelectionState>(
      builder: (context, state) {
        if (state is DueSelected) {
          final DueEntity due = state.dueEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Due ImgUrl -------
              if (due.imgUrl == null) DueImagePicker(imgUrl: due.imgUrl),
              if (due.imgUrl != null)
                AppCircleAvatar(imageSource: due.imgUrl, radius: 100),

              // ----- Due Details Info -------
              Text(due.details ?? 'No details Available',
                  style: AppTextStyles.titleLarge),

              // ----- Due Amount Info -------
              Text(due.amount.toString(), style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No due selected.');
        }
      },
    );
  }
}
