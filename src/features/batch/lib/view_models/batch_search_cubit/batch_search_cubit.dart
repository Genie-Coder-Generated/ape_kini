import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:batch/batch.dart';
import 'package:batch/utils/search_batchs.dart';

part 'batch_search_state.dart';

class BatchSearchCubit extends Cubit<BatchSearchState> {
  BatchSearchCubit({required this.batchListCubit})
      : super(BatchSearchInitial());

  final BatchListCubit batchListCubit;

  Future<void> filterBatchs(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('BatchSearchCubit | filterBatchs | query: $query');

    // Check if the Batch list is available in the BatchListLoaded state
    if (batchListCubit.state is BatchListLoaded) {
      final List<BatchEntity> allBatchs =
          (batchListCubit.state as BatchListLoaded).batchList;

      // Perform the search
      final batchSearchList = searchBatchs(allBatchs: allBatchs, query: query);

      emit(BatchSearchListLoaded(batchSearchList: batchSearchList));
    }
  }
}
