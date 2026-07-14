import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/view_models/batch_list_cubit/batch_list_cubit.dart';
import 'package:batch/view_models/batch_search_cubit/batch_search_cubit.dart';
import 'package:batch/views/widgets/batch_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class BatchListLoader extends StatelessWidget {
  const BatchListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatchSearchCubit, BatchSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is BatchSearchListLoaded &&
            searchState.batchSearchList.isNotEmpty) {
          return BatchListBuilder(batchs: searchState.batchSearchList);
        }
        return RefreshIndicator(
          onRefresh: () => context.read<BatchListCubit>().loadAllBatchs(),
          child: BlocBuilder<BatchListCubit, BatchListState>(
              bloc: context.read<BatchListCubit>()..loadAllBatchs(),
              buildWhen: (previous, current) =>
                  previous != current && current is BatchListLoaded,
              builder: (context, state) {
                if (state is BatchListLoaded) {
                  final List<BatchEntity> batchs = state.batchList;
                  debugPrint('BatchList | batchs length: ${batchs.length}');

                  return BatchListBuilder(batchs: batchs);
                } else if (state is BatchListLoading) {
                  return const BuildLoading();
                } else if (state is BatchListLoadingFailed) {
                  return ErrorMsgBuilder(title: state.message);
                } else {
                  return const StateMessageBuilder(
                      title: 'No Batch Available.');
                }
              }),
        );
      },
    );
  }
}
