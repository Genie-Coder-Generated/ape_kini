import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/view_models/delivery_address_list_cubit/delivery_address_list_cubit.dart';
import 'package:delivery_address/view_models/delivery_address_search_cubit/delivery_address_search_cubit.dart';
import 'package:delivery_address/views/widgets/delivery_address_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class DeliveryAddressListLoader extends StatelessWidget {
  const DeliveryAddressListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DeliveryAddressSearchCubit, DeliveryAddressSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is DeliveryAddressSearchListLoaded &&
            searchState.deliveryAddressSearchList.isNotEmpty) {
          return DeliveryAddressListBuilder(
              deliveryAddresss: searchState.deliveryAddressSearchList);
        }
        return BlocBuilder<DeliveryAddressListCubit, DeliveryAddressListState>(
            bloc: context.read<DeliveryAddressListCubit>()
              ..loadAllDeliveryAddresss(),
            buildWhen: (previous, current) =>
                previous != current && current is DeliveryAddressListLoaded,
            builder: (context, state) {
              if (state is DeliveryAddressListLoaded) {
                final List<DeliveryAddressEntity> deliveryAddresss =
                    state.deliveryAddressList;
                debugPrint(
                    'DeliveryAddressList | deliveryAddresss length: ${deliveryAddresss.length}');

                return DeliveryAddressListBuilder(
                    deliveryAddresss: deliveryAddresss);
              } else if (state is DeliveryAddressListLoading) {
                return const BuildLoading();
              } else if (state is DeliveryAddressListLoadingFailed) {
                return ErrorMsgBuilder(title: state.message);
              } else {
                return const StateMessageBuilder(
                    title: 'No DeliveryAddress Available.');
              }
            });
      },
    );
  }
}
