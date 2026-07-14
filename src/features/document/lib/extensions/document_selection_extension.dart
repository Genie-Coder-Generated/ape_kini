import 'package:document/domain/entities/document_entity.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';

extension DocumentSelectionExtension on DocumentSelectionCubit {
  DocumentEntity? get selectedDocument {
    final state = this.state;
    return state is DocumentSelected ? state.documentEntity : null;
  }
}
