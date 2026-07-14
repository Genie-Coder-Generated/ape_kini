import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_address/delivery_address.dart';
import 'package:delivery_address/utils/search_delivery_addresss.dart';

part 'delivery_address_search_state.dart';

class DeliveryAddressSearchCubit extends Cubit<DeliveryAddressSearchState> {
  DeliveryAddressSearchCubit({required this.deliveryAddressListCubit})
      : super(DeliveryAddressSearchInitial());

  final DeliveryAddressListCubit deliveryAddressListCubit;

  Future<void> filterDeliveryAddresss(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint(
        'DeliveryAddressSearchCubit | filterDeliveryAddresss | query: $query');

    // Check if the DeliveryAddress list is available in the DeliveryAddressListLoaded state
    if (deliveryAddressListCubit.state is DeliveryAddressListLoaded) {
      final List<DeliveryAddressEntity> allDeliveryAddresss =
          (deliveryAddressListCubit.state as DeliveryAddressListLoaded)
              .deliveryAddressList;

      // Perform the search
      final deliveryAddressSearchList = searchDeliveryAddresss(
          allDeliveryAddresss: allDeliveryAddresss, query: query);

      emit(DeliveryAddressSearchListLoaded(
          deliveryAddressSearchList: deliveryAddressSearchList));
    }
  }
}
