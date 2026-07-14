import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:batch/constants/batch_router_path_const.dart';

// Batch selection state class
part 'batch_selection_state.dart';

// Start Batch Selection Cubit from here
class BatchSelectionCubit extends Cubit<BatchSelectionState>
    implements Disposable {
  BatchSelectionCubit() : super(BatchSelectInitial());

  void selectBatch({required BatchEntity batchEntity}) {
    debugPrint('SelectBatchCubit | selectBatch | ${batchEntity.toString()}');
    emit(BatchSelected(batchEntity));
  }

  void unSelectBatch() => emit(BatchUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
