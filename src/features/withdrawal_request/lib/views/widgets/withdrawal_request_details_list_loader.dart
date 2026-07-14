import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/view_models/withdrawal_request_list_cubit/withdrawal_request_list_cubit.dart';
import 'package:withdrawal_request/views/widgets/withdrawal_request_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class WithdrawalRequestDetailsListLoader extends StatelessWidget {
  const WithdrawalRequestDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WithdrawalRequestListCubit, WithdrawalRequestListState>(
        bloc: context.read<WithdrawalRequestListCubit>()
          ..loadAllWithdrawalRequests(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is WithdrawalRequestListLoaded) {
            final List<WithdrawalRequestEntity> withdrawalRequests =
                state.withdrawalRequestList;
            debugPrint(
                'WithdrawalRequestList | withdrawalRequests length: ${withdrawalRequests.length}');

            return WithdrawalRequestDetailsListBuilder(
                withdrawalRequests: withdrawalRequests);
          } else if (state is WithdrawalRequestListLoading) {
            return const BuildLoading();
          } else if (state is WithdrawalRequestListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No WithdrawalRequest Available.');
          }
        });
  }
}
