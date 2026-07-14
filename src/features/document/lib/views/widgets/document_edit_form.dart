import 'package:flutter/material.dart';
import 'package:document/constants/document_txt_const.dart';
import 'document_text_field.dart';
import 'document_form_submit_button.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/view_models/edit_document_cubit/edit_document_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:document/views/widgets/document_image_picker.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class DocumentEditForm extends StatelessWidget {
  const DocumentEditForm({super.key, this.document});

  final DocumentEntity? document;

  @override
  Widget build(BuildContext context) {
    final editDocumentCubit = context.read<EditDocumentCubit>();
    final formKey = editDocumentCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditDocumentCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editDocumentCubit.state.isUpdate || document?.id != null
                  ? DocumentTxtConst.updateDocument
                  : DocumentTxtConst.newDocument,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Document Document Image Picker -------
            DocumentImagePicker(
              imgUrl: document?.documentImage,
              onChanged: context
                  .read<EditDocumentCubit>()
                  .documentImageFieldCubit
                  .selectImage,
            ),

            // ----- Document Document Number input Field -------
            DocumentTextField(
              labelText: DocumentTxtConst.documentDocumentNumber,
              hintText: DocumentTxtConst.enterDocumentDocumentNumber,
              fieldCubit: editDocumentCubit.documentNumberFieldCubit,
            ),

            // ----- Document Expiry Date Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditDocumentCubit>().expiryDateFieldCubit,
              labelText: 'Select Expiry Date',
              placeholderText: 'Tap to pick Expiry Date',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Document Verified At Date Time Picker -------
            AppDatePicker(
              cubit: context.read<EditDocumentCubit>().verifiedAtFieldCubit,
              labelText: 'Select Verified At',
              placeholderText: 'Tap to pick Verified At',
              formatter: DateFormat('yyyy-MM-dd'),
            ),

            // ----- Document Verified By ID input Field -------
            DocumentTextField(
              labelText: DocumentTxtConst.documentVerifiedById,
              hintText: DocumentTxtConst.enterDocumentVerifiedById,
              fieldCubit: editDocumentCubit.verifiedByIdFieldCubit,
            ),

            // ----- Document Verified By Name input Field -------
            DocumentTextField(
              labelText: DocumentTxtConst.documentVerifiedByName,
              hintText: DocumentTxtConst.enterDocumentVerifiedByName,
              fieldCubit: editDocumentCubit.verifiedByNameFieldCubit,
            ),

            // ----- Document Notes input Field -------
            DocumentTextField(
              labelText: DocumentTxtConst.documentNotes,
              hintText: DocumentTxtConst.enterDocumentNotes,
              fieldCubit: editDocumentCubit.notesFieldCubit,
            ),

            const SizedBox(height: 8),

            DocumentFormSubmitButton(documentId: document?.id),
          ],
        ),
      ),
    );
  }
}
