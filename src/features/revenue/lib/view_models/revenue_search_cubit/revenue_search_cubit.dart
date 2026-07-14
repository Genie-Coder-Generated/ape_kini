import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:revenue/revenue.dart';
import 'package:revenue/utils/search_revenues.dart';

part 'revenue_search_state.dart';

class RevenueSearchCubit extends Cubit<RevenueSearchState> {
  RevenueSearchCubit({required this.revenueListCubit})
      : super(RevenueSearchInitial());

  final RevenueListCubit revenueListCubit;

  Future<void> filterRevenues(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('RevenueSearchCubit | filterRevenues | query: $query');

    // Check if the Revenue list is available in the RevenueListLoaded state
    if (revenueListCubit.state is RevenueListLoaded) {
      final List<RevenueEntity> allRevenues =
          (revenueListCubit.state as RevenueListLoaded).revenueList;

      // Perform the search
      final revenueSearchList =
          searchRevenues(allRevenues: allRevenues, query: query);

      emit(RevenueSearchListLoaded(revenueSearchList: revenueSearchList));
    }
  }
}
