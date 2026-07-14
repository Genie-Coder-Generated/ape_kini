import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class DocumentDetailsListItem extends StatelessWidget {
  const DocumentDetailsListItem({
    super.key,
    required this.document,
  });

  final DocumentEntity document;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<DocumentSelectionCubit>()
          .selectDocument(documentEntity: document),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      document.documentType?.name ?? 'Document Type',
                      style: AppTextStyles.titleSmall,
                    ),
                    Text(
                      document.documentNumber ?? 'Document Number',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),
              Text(
                document.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
