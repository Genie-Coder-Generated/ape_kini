import 'package:flutter/material.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:document/views/widgets/document_list_item.dart';

class DocumentListBuilder extends StatelessWidget {
  const DocumentListBuilder({super.key, required this.documents});

  final List<DocumentEntity> documents;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<DocumentEntity>(
      listData: documents,
      child: (DocumentEntity document) => DocumentListItem(document: document),
    );
  }
}
