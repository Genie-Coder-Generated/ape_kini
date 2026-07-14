import 'package:data_parser/data_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class DocumentListItem extends StatelessWidget {
  const DocumentListItem({
    super.key,
    required this.document,
  });

  final DocumentEntity document;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<DocumentSelectionCubit>()
              .selectDocument(documentEntity: document),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            document.documentType?.name ?? 'Document Type',
            style: AppTextStyles.titleSmall,
          ),
          subtitle: Text(
            document.documentNumber ?? 'Document Number',
            style: AppTextStyles.subtitle,
          ),
          trailing: Text(
            document.createdAt?.toTimeAgo ?? '',
            style: AppTextStyles.caption,
          ),
        ),
      ),
    );
  }
}
