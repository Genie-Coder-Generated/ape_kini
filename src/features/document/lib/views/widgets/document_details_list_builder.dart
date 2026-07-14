import 'package:flutter/material.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/views/widgets/document_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class DocumentDetailsListBuilder extends StatelessWidget {
  const DocumentDetailsListBuilder({super.key, required this.documents});

  final List<DocumentEntity> documents;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<DocumentEntity>(
      child: Column(
        children: documents
            .map((DocumentEntity document) =>
                DocumentDetailsListItem(document: document))
            .toList(),
      ),
    );
  }
}
