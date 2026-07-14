import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:revenue/view_models/revenue_list_cubit/revenue_list_cubit.dart';
import 'package:revenue/view_models/revenue_search_cubit/revenue_search_cubit.dart';
import 'package:revenue/views/widgets/revenue_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class RevenueListLoader extends StatelessWidget {
  const RevenueListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RevenueSearchCubit, RevenueSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is RevenueSearchListLoaded &&
            searchState.revenueSearchList.isNotEmpty) {
          return RevenueListBuilder(revenues: searchState.revenueSearchList);
        }
        return RefreshIndicator(
          onRefresh: () => context.read<RevenueListCubit>().loadAllRevenues(),
          child: BlocBuilder<RevenueListCubit, RevenueListState>(
              bloc: context.read<RevenueListCubit>()..loadAllRevenues(),
              buildWhen: (previous, current) =>
                  previous != current && current is RevenueListLoaded,
              builder: (context, state) {
                if (state is RevenueListLoaded) {
                  final List<RevenueEntity> revenues = state.revenueList;
                  debugPrint(
                      'RevenueList | revenues length: ${revenues.length}');

                  return RevenueListBuilder(revenues: revenues);
                } else if (state is RevenueListLoading) {
                  return const BuildLoading();
                } else if (state is RevenueListLoadingFailed) {
                  return ErrorMsgBuilder(title: state.message);
                } else {
                  return const StateMessageBuilder(
                      title: 'No Revenue Available.');
                }
              }),
        );
      },
    );
  }
}
