import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/view_models/edit_document_cubit/edit_document_cubit.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/views/widgets/document_edit_form.dart';

class DocumentEditScreen extends StatelessWidget {
  const DocumentEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DocumentSelectionCubit, DocumentSelectionState>(
      builder: (context, state) {
        final DocumentEntity? document = _getSelectedDocument(state);

        return WidgetInitializer<DocumentEntity?>(
          args: document,
          onInit: (entity) =>
              context.read<EditDocumentCubit>().initialize(entity),
          // Document Edit Form to Add or Update Document Info
          child: DocumentEditForm(document: document),
        );
      },
    );
  }

  DocumentEntity? _getSelectedDocument(DocumentSelectionState state) {
    return state is DocumentSelected ? state.documentEntity : null;
  }
}
