import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/view_models/payment_ref_list_cubit/payment_ref_list_cubit.dart';
import 'package:payment_ref/views/widgets/payment_ref_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class PaymentRefDetailsListLoader extends StatelessWidget {
  const PaymentRefDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PaymentRefListCubit, PaymentRefListState>(
        bloc: context.read<PaymentRefListCubit>()..loadAllPaymentRefs(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is PaymentRefListLoaded) {
            final List<PaymentRefEntity> paymentRefs = state.paymentRefList;
            debugPrint(
                'PaymentRefList | paymentRefs length: ${paymentRefs.length}');

            return PaymentRefDetailsListBuilder(paymentRefs: paymentRefs);
          } else if (state is PaymentRefListLoading) {
            return const BuildLoading();
          } else if (state is PaymentRefListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No PaymentRef Available.');
          }
        });
  }
}
