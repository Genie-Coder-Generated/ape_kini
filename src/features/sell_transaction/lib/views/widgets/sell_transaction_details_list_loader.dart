import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:sell_transaction/domain/entities/sell_transaction_entity.dart';
import 'package:sell_transaction/view_models/sell_transaction_list_cubit/sell_transaction_list_cubit.dart';
import 'package:sell_transaction/views/widgets/sell_transaction_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class SellTransactionDetailsListLoader extends StatelessWidget {
  const SellTransactionDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () =>
          context.read<SellTransactionListCubit>().loadAllSellTransactions(),
      child: BlocBuilder<SellTransactionListCubit, SellTransactionListState>(
          bloc: context.read<SellTransactionListCubit>()
            ..loadAllSellTransactions(),
          buildWhen: (previous, current) => previous != current,
          builder: (context, state) {
            if (state is SellTransactionListLoaded) {
              final List<SellTransactionEntity> sellTransactions =
                  state.sellTransactionList;
              debugPrint(
                  'SellTransactionList | sellTransactions length: ${sellTransactions.length}');

              return SellTransactionDetailsListBuilder(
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
  }
}
