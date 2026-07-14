import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/view_models/revenue_list_cubit/revenue_list_cubit.dart';
import 'package:revenue/views/widgets/revenue_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class RevenueDetailsListLoader extends StatelessWidget {
  const RevenueDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () => context.read<RevenueListCubit>().loadAllRevenues(),
      child: BlocBuilder<RevenueListCubit, RevenueListState>(
          bloc: context.read<RevenueListCubit>()..loadAllRevenues(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is RevenueListLoaded) {
              final List<RevenueEntity> revenues = state.revenueList;
              debugPrint('RevenueList | revenues length: ${revenues.length}');

              return RevenueDetailsListBuilder(revenues: revenues);
            } else if (state is RevenueListLoading) {
              return const BuildLoading();
            } else if (state is RevenueListLoadingFailed) {
              return ErrorMsgBuilder(title: state.message);
            } else {
              return const StateMessageBuilder(title: 'No Revenue Available.');
            }
          }),
    );
  }
}
