import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/view_models/earning_list_cubit/earning_list_cubit.dart';
import 'package:earning/views/widgets/earning_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class EarningDetailsListLoader extends StatelessWidget {
  const EarningDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EarningListCubit, EarningListState>(
        bloc: context.read<EarningListCubit>()..loadAllEarnings(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is EarningListLoaded) {
            final List<EarningEntity> earnings = state.earningList;
            debugPrint('EarningList | earnings length: ${earnings.length}');

            return EarningDetailsListBuilder(earnings: earnings);
          } else if (state is EarningListLoading) {
            return const BuildLoading();
          } else if (state is EarningListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Earning Available.');
          }
        });
  }
}
