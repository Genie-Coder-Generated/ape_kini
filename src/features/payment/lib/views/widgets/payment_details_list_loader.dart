import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/view_models/payment_list_cubit/payment_list_cubit.dart';
import 'package:payment/views/widgets/payment_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class PaymentDetailsListLoader extends StatelessWidget {
  const PaymentDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentListCubit, PaymentListState>(
        bloc: context.read<PaymentListCubit>()..loadAllPayments(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is PaymentListLoaded) {
            final List<PaymentEntity> payments = state.paymentList;
            debugPrint('PaymentList | payments length: ${payments.length}');

            return PaymentDetailsListBuilder(payments: payments);
          } else if (state is PaymentListLoading) {
            return const BuildLoading();
          } else if (state is PaymentListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Payment Available.');
          }
        });
  }
}
