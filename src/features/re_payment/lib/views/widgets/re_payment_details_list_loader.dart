import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/view_models/re_payment_list_cubit/re_payment_list_cubit.dart';
import 'package:re_payment/views/widgets/re_payment_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class RePaymentDetailsListLoader extends StatelessWidget {
  const RePaymentDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RePaymentListCubit, RePaymentListState>(
        bloc: context.read<RePaymentListCubit>()..loadAllRePayments(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is RePaymentListLoaded) {
            final List<RePaymentEntity> rePayments = state.rePaymentList;
            debugPrint(
                'RePaymentList | rePayments length: ${rePayments.length}');

            return RePaymentDetailsListBuilder(rePayments: rePayments);
          } else if (state is RePaymentListLoading) {
            return const BuildLoading();
          } else if (state is RePaymentListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No RePayment Available.');
          }
        });
  }
}
