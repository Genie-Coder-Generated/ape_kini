import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:cash/domain/entities/cash_entity.dart';
import 'package:cash/view_models/cash_list_cubit/cash_list_cubit.dart';
import 'package:cash/views/widgets/cash_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class CashDetailsListLoader extends StatelessWidget {
  const CashDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CashListCubit, CashListState>(
        bloc: context.read<CashListCubit>()..loadAllCashs(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is CashListLoaded) {
            final List<CashEntity> cashs = state.cashList;
            debugPrint('CashList | cashs length: ${cashs.length}');

            return CashDetailsListBuilder(cashs: cashs);
          } else if (state is CashListLoading) {
            return const BuildLoading();
          } else if (state is CashListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Cash Available.');
          }
        });
  }
}
