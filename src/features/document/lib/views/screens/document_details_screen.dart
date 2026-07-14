import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:document/views/widgets/create_document_float_btn.dart';

import 'package:document/views/widgets/document_details_app_bar.dart';

import 'package:document/views/widgets/build_document_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';

class DocumentDetailsScreen extends StatelessWidget {
  const DocumentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<DocumentSelectionCubit>().unSelectDocument(),
      child: Scaffold(
        appBar: const DocumentDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildDocumentDetails(),
        ),
        floatingActionButton: const CreateDocumentFloatBtn(),
      ),
    );
  }
}
