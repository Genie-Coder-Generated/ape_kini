import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/view_models/sell_transaction_list_cubit/sell_transaction_list_cubit.dart';
import 'package:sell_transaction/view_models/sell_transaction_search_cubit/sell_transaction_search_cubit.dart';
import 'package:sell_transaction/views/widgets/sell_transaction_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SellTransactionListLoader extends StatelessWidget {
  const SellTransactionListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SellTransactionSearchCubit, SellTransactionSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is SellTransactionSearchListLoaded &&
            searchState.sellTransactionSearchList.isNotEmpty) {
          return SellTransactionListBuilder(
              sellTransactions: searchState.sellTransactionSearchList);
        }
        return RefreshIndicator(
          onRefresh: () => context
              .read<SellTransactionListCubit>()
              .loadAllSellTransactions(),
          child:
              BlocBuilder<SellTransactionListCubit, SellTransactionListState>(
                  bloc: context.read<SellTransactionListCubit>()
                    ..loadAllSellTransactions(),
                  buildWhen: (previous, current) =>
                      previous != current &&
                      current is SellTransactionListLoaded,
                  builder: (context, state) {
                    if (state is SellTransactionListLoaded) {
                      final List<SellTransactionEntity> sellTransactions =
                          state.sellTransactionList;
                      debugPrint(
                          'SellTransactionList | sellTransactions length: ${sellTransactions.length}');

                      return SellTransactionListBuilder(
                          sellTransactions: sellTransactions);
                    } else if (state is SellTransactionListLoading) {
                      return const BuildLoading();
                    } else if (state is SellTransactionListLoadingFailed) {
                      return ErrorMsgBuilder(title: state.message);
                    } else {
                      return const StateMessageBuilder(
                          title: 'No SellTransaction Available.');
                    }
                  }),
        );
      },
    );
  }
}
