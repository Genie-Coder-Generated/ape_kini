import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';
import 'package:document/view_models/edit_document_cubit/edit_document_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:document/constants/document_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'document_image_picker.dart';

class BuildDocumentDetails extends StatelessWidget {
  const BuildDocumentDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DocumentSelectionCubit, DocumentSelectionState>(
      builder: (context, state) {
        if (state is DocumentSelected) {
          final DocumentEntity document = state.documentEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Document DocumentImage -------
              if (document.documentImage == null)
                DocumentImagePicker(imgUrl: document.documentImage),
              if (document.documentImage != null)
                AppCircleAvatar(
                    imageSource: document.documentImage, radius: 100),

              // ----- Document DocumentNumber Info -------
              Text(document.documentNumber ?? 'No documentNumber Available',
                  style: AppTextStyles.titleLarge),

              // ----- Document ExpiryDate Date Time Picker -------
              // ---- todo! make DocumentDatePicker widget
              AppDatePicker(
                cubit: context.read<EditDocumentCubit>().expiryDateFieldCubit,
                labelText: 'Select Expiry Date',
                placeholderText: 'Tap to pick Expiry Date',
                formatter: DateFormat('yyyy-MM-dd'),
              ),

              // ----- Document VerifiedAt Date Time Picker -------
              // ---- todo! make DocumentDatePicker widget
              AppDatePicker(
                cubit: context.read<EditDocumentCubit>().verifiedAtFieldCubit,
                labelText: 'Select Verified At',
                placeholderText: 'Tap to pick Verified At',
                formatter: DateFormat('yyyy-MM-dd'),
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No document selected.');
        }
      },
    );
  }
}
