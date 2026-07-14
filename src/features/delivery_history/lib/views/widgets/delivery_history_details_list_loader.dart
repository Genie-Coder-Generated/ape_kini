import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/view_models/delivery_history_list_cubit/delivery_history_list_cubit.dart';
import 'package:delivery_history/views/widgets/delivery_history_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class DeliveryHistoryDetailsListLoader extends StatelessWidget {
  const DeliveryHistoryDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryHistoryListCubit, DeliveryHistoryListState>(
        bloc: context.read<DeliveryHistoryListCubit>()
          ..loadAllDeliveryHistories(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is DeliveryHistoryListLoaded) {
            final List<DeliveryHistoryEntity> deliveryHistories =
                state.deliveryHistoryList;
            debugPrint(
                'DeliveryHistoryList | deliveryHistories length: ${deliveryHistories.length}');

            return DeliveryHistoryDetailsListBuilder(
                deliveryHistories: deliveryHistories);
          } else if (state is DeliveryHistoryListLoading) {
            return const BuildLoading();
          } else if (state is DeliveryHistoryListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No DeliveryHistory Available.');
          }
        });
  }
}
