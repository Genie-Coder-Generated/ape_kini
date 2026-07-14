import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/view_models/delivery_list_cubit/delivery_list_cubit.dart';
import 'package:delivery/views/widgets/delivery_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class DeliveryDetailsListLoader extends StatelessWidget {
  const DeliveryDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryListCubit, DeliveryListState>(
        bloc: context.read<DeliveryListCubit>()..loadAllDeliveries(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is DeliveryListLoaded) {
            final List<DeliveryEntity> deliveries = state.deliveryList;
            debugPrint(
                'DeliveryList | deliveries length: ${deliveries.length}');

            return DeliveryDetailsListBuilder(deliveries: deliveries);
          } else if (state is DeliveryListLoading) {
            return const BuildLoading();
          } else if (state is DeliveryListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Delivery Available.');
          }
        });
  }
}
