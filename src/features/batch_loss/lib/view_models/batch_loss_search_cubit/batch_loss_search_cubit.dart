import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:batch_loss/batch_loss.dart';
import 'package:batch_loss/utils/search_batch_losss.dart';

part 'batch_loss_search_state.dart';

class BatchLossSearchCubit extends Cubit<BatchLossSearchState> {
  BatchLossSearchCubit({required this.batchLossListCubit})
      : super(BatchLossSearchInitial());

  final BatchLossListCubit batchLossListCubit;

  Future<void> filterBatchLosss(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('BatchLossSearchCubit | filterBatchLosss | query: $query');

    // Check if the BatchLoss list is available in the BatchLossListLoaded state
    if (batchLossListCubit.state is BatchLossListLoaded) {
      final List<BatchLossEntity> allBatchLosss =
          (batchLossListCubit.state as BatchLossListLoaded).batchLossList;

      // Perform the search
      final batchLossSearchList =
          searchBatchLosss(allBatchLosss: allBatchLosss, query: query);

      emit(BatchLossSearchListLoaded(batchLossSearchList: batchLossSearchList));
    }
  }
}
