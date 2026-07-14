import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:document/domain/entities/document_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:document/constants/document_router_path_const.dart';

// Document selection state class
part 'document_selection_state.dart';

// Start Document Selection Cubit from here
class DocumentSelectionCubit extends Cubit<DocumentSelectionState>
    implements Disposable {
  DocumentSelectionCubit() : super(DocumentSelectInitial());

  void selectDocument({required DocumentEntity documentEntity}) {
    debugPrint(
        'SelectDocumentCubit | selectDocument | ${documentEntity.toString()}');
    emit(DocumentSelected(documentEntity));
  }

  void unSelectDocument() => emit(DocumentUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
