import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:payment_transaction/domain/entities/payment_transaction_entity.dart';
import 'package:payment_transaction/view_models/payment_transaction_list_cubit/payment_transaction_list_cubit.dart';
import 'package:payment_transaction/views/widgets/payment_transaction_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class PaymentTransactionDetailsListLoader extends StatelessWidget {
  const PaymentTransactionDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentTransactionListCubit,
            PaymentTransactionListState>(
        bloc: context.read<PaymentTransactionListCubit>()
          ..loadAllPaymentTransactions(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is PaymentTransactionListLoaded) {
            final List<PaymentTransactionEntity> paymentTransactions =
                state.paymentTransactionList;
            debugPrint(
                'PaymentTransactionList | paymentTransactions length: ${paymentTransactions.length}');

            return PaymentTransactionDetailsListBuilder(
                paymentTransactions: paymentTransactions);
          } else if (state is PaymentTransactionListLoading) {
            return const BuildLoading();
          } else if (state is PaymentTransactionListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No PaymentTransaction Available.');
          }
        });
  }
}
