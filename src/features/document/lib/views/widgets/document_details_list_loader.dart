import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:document/view_models/document_list_cubit/document_list_cubit.dart';
import 'package:document/views/widgets/document_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class DocumentDetailsListLoader extends StatelessWidget {
  const DocumentDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DocumentListCubit, DocumentListState>(
        bloc: context.read<DocumentListCubit>()..loadAllDocuments(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is DocumentListLoaded) {
            final List<DocumentEntity> documents = state.documentList;
            debugPrint('DocumentList | documents length: ${documents.length}');

            return DocumentDetailsListBuilder(documents: documents);
          } else if (state is DocumentListLoading) {
            return const BuildLoading();
          } else if (state is DocumentListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Document Available.');
          }
        });
  }
}
