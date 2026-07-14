import 'package:document/view_models/save_document_list_cubit/save_document_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeDocumentGetItDI() {
  /// ----------------- Document Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveDocumentListCubit(
        riderSelectionCubit: sl(),
        documentDataManager: sl(),
      ));
}
