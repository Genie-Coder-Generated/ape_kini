import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/view_models/delivery_item_list_cubit/delivery_item_list_cubit.dart';
import 'package:delivery_item/views/widgets/delivery_item_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class DeliveryItemDetailsListLoader extends StatelessWidget {
  const DeliveryItemDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryItemListCubit, DeliveryItemListState>(
        bloc: context.read<DeliveryItemListCubit>()..loadAllDeliveryItems(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is DeliveryItemListLoaded) {
            final List<DeliveryItemEntity> deliveryItems =
                state.deliveryItemList;
            debugPrint(
                'DeliveryItemList | deliveryItems length: ${deliveryItems.length}');

            return DeliveryItemDetailsListBuilder(deliveryItems: deliveryItems);
          } else if (state is DeliveryItemListLoading) {
            return const BuildLoading();
          } else if (state is DeliveryItemListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(
                title: 'No DeliveryItem Available.');
          }
        });
  }
}
