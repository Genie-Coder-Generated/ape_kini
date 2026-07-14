import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:refund_transaction/domain/entities/refund_transaction_entity.dart';
import 'package:refund_transaction/view_models/refund_transaction_list_cubit/refund_transaction_list_cubit.dart';
import 'package:refund_transaction/view_models/refund_transaction_search_cubit/refund_transaction_search_cubit.dart';
import 'package:refund_transaction/views/widgets/refund_transaction_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class RefundTransactionListLoader extends StatelessWidget {
  const RefundTransactionListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RefundTransactionSearchCubit,
        RefundTransactionSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is RefundTransactionSearchListLoaded &&
            searchState.refundTransactionSearchList.isNotEmpty) {
          return RefundTransactionListBuilder(
              refundTransactions: searchState.refundTransactionSearchList);
        }
        return RefreshIndicator(
          onRefresh: () => context
              .read<RefundTransactionListCubit>()
              .loadAllRefundTransactions(),
          child: BlocBuilder<RefundTransactionListCubit,
                  RefundTransactionListState>(
              bloc: context.read<RefundTransactionListCubit>()
                ..loadAllRefundTransactions(),
              buildWhen: (previous, current) =>
                  previous != current && current is RefundTransactionListLoaded,
              builder: (context, state) {
                if (state is RefundTransactionListLoaded) {
                  final List<RefundTransactionEntity> refundTransactions =
                      state.refundTransactionList;
                  debugPrint(
                      'RefundTransactionList | refundTransactions length: ${refundTransactions.length}');

                  return RefundTransactionListBuilder(
                      refundTransactions: refundTransactions);
                } else if (state is RefundTransactionListLoading) {
                  return const BuildLoading();
                } else if (state is RefundTransactionListLoadingFailed) {
                  return ErrorMsgBuilder(title: state.message);
                } else {
                  return const StateMessageBuilder(
                      title: 'No RefundTransaction Available.');
                }
              }),
        );
      },
    );
  }
}
