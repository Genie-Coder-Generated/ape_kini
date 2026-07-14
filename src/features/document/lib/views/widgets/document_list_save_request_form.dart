import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/assets/mock_data/fake_document_data.dart';
import 'package:document/view_models/save_document_list_cubit/save_document_list_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_button/reusable_button.dart';

class DocumentListSaveRequestForm extends StatelessWidget {
  const DocumentListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () => context
            .read<SaveDocumentListCubit>()
            .saveDocuments(documents: fakeDocuments),
      ),
    );
  }
}
