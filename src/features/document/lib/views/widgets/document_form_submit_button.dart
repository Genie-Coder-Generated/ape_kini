import 'package:document/constants/document_txt_const.dart';
import 'package:document/view_models/edit_document_cubit/edit_document_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_button/reusable_button.dart';
import 'package:submission_state/submission_state.dart';

class DocumentFormSubmitButton extends StatelessWidget {
  final String? documentId;

  const DocumentFormSubmitButton({super.key, required this.documentId});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditDocumentCubit, EditDocumentState>(
      listenWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      listener: _handleListener,
      buildWhen: (prev, curr) => prev.formStatus != curr.formStatus,
      builder: (context, state) {
        final isLoading = state.formStatus is FormSubmitting;
        final cubit = context.read<EditDocumentCubit>();

        return AppButton(
          title: documentId == null
              ? DocumentTxtConst.save
              : DocumentTxtConst.update,
          loading: isLoading,
          disableTouchWhenLoading: true,
          onPressed: () => cubit.submitDocumentForm(documentId: documentId),
        );
      },
    );
  }

  void _handleListener(BuildContext context, EditDocumentState state) {
    if (state.formStatus is SubmissionSuccess) {
      Navigator.pop(context); // Close bottom sheet
    } else if (state.formStatus is SubmissionFailed) {
      final error = (state.formStatus as SubmissionFailed).message;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
    }
  }
}
