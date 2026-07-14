import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:batch_loss/constants/batch_loss_router_path_const.dart';

// BatchLoss selection state class
part 'batch_loss_selection_state.dart';

// Start BatchLoss Selection Cubit from here
class BatchLossSelectionCubit extends Cubit<BatchLossSelectionState>
    implements Disposable {
  BatchLossSelectionCubit() : super(BatchLossSelectInitial());

  void selectBatchLoss({required BatchLossEntity batchLossEntity}) {
    debugPrint(
        'SelectBatchLossCubit | selectBatchLoss | ${batchLossEntity.toString()}');
    emit(BatchLossSelected(batchLossEntity));
  }

  void unSelectBatchLoss() => emit(BatchLossUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
