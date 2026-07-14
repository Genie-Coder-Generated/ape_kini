import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/view_models/batch_loss_list_cubit/batch_loss_list_cubit.dart';
import 'package:batch_loss/views/widgets/batch_loss_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class BatchLossDetailsListLoader extends StatelessWidget {
  const BatchLossDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<BatchLossListCubit>().loadAllBatchLosss(),
      child: BlocBuilder<BatchLossListCubit, BatchLossListState>(
          bloc: context.read<BatchLossListCubit>()..loadAllBatchLosss(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is BatchLossListLoaded) {
              final List<BatchLossEntity> batchLosss = state.batchLossList;
              debugPrint(
                  'BatchLossList | batchLosss length: ${batchLosss.length}');

              return BatchLossDetailsListBuilder(batchLosss: batchLosss);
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
  }
}
