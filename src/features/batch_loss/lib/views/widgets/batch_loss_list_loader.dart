import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/view_models/batch_loss_list_cubit/batch_loss_list_cubit.dart';
import 'package:batch_loss/view_models/batch_loss_search_cubit/batch_loss_search_cubit.dart';
import 'package:batch_loss/views/widgets/batch_loss_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class BatchLossListLoader extends StatelessWidget {
  const BatchLossListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BatchLossSearchCubit, BatchLossSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is BatchLossSearchListLoaded &&
            searchState.batchLossSearchList.isNotEmpty) {
          return BatchLossListBuilder(
              batchLosss: searchState.batchLossSearchList);
        }
        return RefreshIndicator(
          onRefresh: () =>
              context.read<BatchLossListCubit>().loadAllBatchLosss(),
          child: BlocBuilder<BatchLossListCubit, BatchLossListState>(
              bloc: context.read<BatchLossListCubit>()..loadAllBatchLosss(),
              buildWhen: (previous, current) =>
                  previous != current && current is BatchLossListLoaded,
              builder: (context, state) {
                if (state is BatchLossListLoaded) {
                  final List<BatchLossEntity> batchLosss = state.batchLossList;
                  debugPrint(
                      'BatchLossList | batchLosss length: ${batchLosss.length}');

                  return BatchLossListBuilder(batchLosss: batchLosss);
                } else if (state is BatchLossListLoading) {
                  return const BuildLoading();
                } else if (state is BatchLossListLoadingFailed) {
                  return ErrorMsgBuilder(title: state.message);
                } else {
                  return const StateMessageBuilder(
                      title: 'No BatchLoss Available.');
                }
              }),
        );
      },
    );
  }
}
