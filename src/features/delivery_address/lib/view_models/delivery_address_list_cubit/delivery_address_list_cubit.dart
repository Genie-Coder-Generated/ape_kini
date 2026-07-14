import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:delivery_address/applications/data/models/delivery_address_list_query.dart';
import 'package:delivery_address/delivery_address.dart';

// ----- DeliveryAddress List Cubit state ------
part 'delivery_address_list_state.dart';

// DeliveryAddress List Cubit
class DeliveryAddressListCubit extends Cubit<DeliveryAddressListState> {
  DeliveryAddressListCubit({required this.getStreamAllDeliveryAddresss})
      : super(DeliveryAddressListInitial());

  final GetStreamAllDeliveryAddresss getStreamAllDeliveryAddresss;

  // -------- Load Stream DeliveryAddress List --------
  void loadAllDeliveryAddresss() {
    debugPrint('DeliveryAddressCubit | loadAllDeliveryAddresss | ');
    getStreamAllDeliveryAddresss.loadStreamData(
      params: DeliveryAddressListQuery(),
      onLoading: () => emit(DeliveryAddressListLoading()),
      onEmpty: () => emit(DeliveryAddressListEmpty()),
      onSuccess: (deliveryAddressList) => emit(
          DeliveryAddressListLoaded(deliveryAddressList: deliveryAddressList)),
      onFailed: (message) =>
          emit(DeliveryAddressListLoadingFailed(message: message)),
    );
  }
}
