import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:batch/domain/entities/batch_entity.dart';
import 'package:batch/view_models/batch_list_cubit/batch_list_cubit.dart';
import 'package:batch/views/widgets/batch_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class BatchDetailsListLoader extends StatelessWidget {
  const BatchDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<BatchListCubit>().loadAllBatchs(),
      child: BlocBuilder<BatchListCubit, BatchListState>(
          bloc: context.read<BatchListCubit>()..loadAllBatchs(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is BatchListLoaded) {
              final List<BatchEntity> batchs = state.batchList;
              debugPrint('BatchList | batchs length: ${batchs.length}');

              return BatchDetailsListBuilder(batchs: batchs);
            } else if (state is BatchListLoading) {
              return const BuildLoading();
            } else if (state is BatchListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(title: 'No Batch Available.');
            }
          }),
    );
  }
}
