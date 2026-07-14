import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:document/views/widgets/create_document_float_btn.dart';

import 'package:document/views/widgets/document_app_bar.dart';

import 'package:document/views/widgets/document_list_loader.dart';

class DocumentScreen extends StatelessWidget {
  const DocumentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DocumentAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const DocumentListLoader(),
      ),
      floatingActionButton: const CreateDocumentFloatBtn(),
    );
  }
}
