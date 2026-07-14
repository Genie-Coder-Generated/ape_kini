import 'package:order/data/enums/order_type.dart';

import 'package:delivery/domain/entities/delivery_order_snapshot_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:delivery_address/domain/entities/delivery_address_entity.dart';

import 'package:delivery_address/applications/managers/delivery_address_form_manager.dart';

import 'package:data_parser/data_parser.dart';

class DeliveryOrderSnapshotFormManager {
  DeliveryOrderSnapshotFormManager({
    required this.totalItemsFieldCubit,
    required this.payableAmountFieldCubit,
    required this.deliveredAtFieldCubit,
    required this.deliveryAddressFormManager,
    required this.orderTypeFieldCubit,
    required this.customerNameFieldCubit,
    required this.customerPhoneFieldCubit,
    required this.deliveryNoteFieldCubit,
    required this.proofOfDeliveryFieldCubit,
    required this.customerSignatureFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit totalItemsFieldCubit;

  final TextFieldCubit payableAmountFieldCubit;

  final DateTimeCubit deliveredAtFieldCubit;

  final DeliveryAddressFormManager deliveryAddressFormManager;

  final EnumOptionCubit<OrderType> orderTypeFieldCubit;

  final TextFieldCubit customerNameFieldCubit;

  final TextFieldCubit customerPhoneFieldCubit;

  final TextFieldCubit deliveryNoteFieldCubit;

  final TextFieldCubit proofOfDeliveryFieldCubit;

  final TextFieldCubit customerSignatureFieldCubit;

  // ------- Getters -------

  TextFieldCubit get totalItemsCubit => totalItemsFieldCubit;

  TextFieldCubit get payableAmountCubit => payableAmountFieldCubit;

  DateTimeCubit get deliveredAtCubit => deliveredAtFieldCubit;

  DeliveryAddressFormManager get deliveryAddressManager =>
      deliveryAddressFormManager;

  EnumOptionCubit<OrderType> get orderTypeCubit => orderTypeFieldCubit;

  TextFieldCubit get customerNameCubit => customerNameFieldCubit;

  TextFieldCubit get customerPhoneCubit => customerPhoneFieldCubit;

  TextFieldCubit get deliveryNoteCubit => deliveryNoteFieldCubit;

  TextFieldCubit get proofOfDeliveryCubit => proofOfDeliveryFieldCubit;

  TextFieldCubit get customerSignatureCubit => customerSignatureFieldCubit;

  // ------- Value getters -------

  int? get totalItems => totalItemsFieldCubit.state.value?.toInt();

  double? get payableAmount => payableAmountFieldCubit.state.value?.toDouble();

  DateTime? get deliveredAt => deliveredAtFieldCubit.state.value;

  DeliveryAddressEntity? get deliveryAddress =>
      deliveryAddressFormManager.getDeliveryAddressEntity();

  OrderType? get orderType => orderTypeFieldCubit.state.selectedOption?.type;

  String? get customerName => customerNameFieldCubit.state.value;

  String? get customerPhone => customerPhoneFieldCubit.state.value;

  String? get deliveryNote => deliveryNoteFieldCubit.state.value;

  String? get proofOfDelivery => proofOfDeliveryFieldCubit.state.value;

  String? get customerSignature => customerSignatureFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      deliveryAddressFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    totalItemsFieldCubit.clear();

    payableAmountFieldCubit.clear();

    deliveredAtFieldCubit.clear();

    deliveryAddressFormManager.clear();

    orderTypeFieldCubit.unSelectOption();

    customerNameFieldCubit.clear();

    customerPhoneFieldCubit.clear();

    deliveryNoteFieldCubit.clear();

    proofOfDeliveryFieldCubit.clear();

    customerSignatureFieldCubit.clear();

    debugPrint('DeliveryOrderSnapshotFormManager | clear |'
        '\n totalItems: ${totalItemsFieldCubit.state.value}'
        '\n payableAmount: ${payableAmountFieldCubit.state.value}'
        '\n deliveredAt: ${deliveredAtFieldCubit.state.value}'
        '\n orderType: ${orderTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n customerName: ${customerNameFieldCubit.state.value}'
        '\n customerPhone: ${customerPhoneFieldCubit.state.value}'
        '\n deliveryNote: ${deliveryNoteFieldCubit.state.value}'
        '\n proofOfDelivery: ${proofOfDeliveryFieldCubit.state.value}'
        '\n customerSignature: ${customerSignatureFieldCubit.state.value}');
  }

  /// ------- Get DeliveryOrderSnapshotEntity from form -------
  DeliveryOrderSnapshotEntity? getDeliveryOrderSnapshotEntity({
    String? deliveryId,
  }) {
    // Validation is only required if creating a new delivery
    final bool isCreating = deliveryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DeliveryOrderSnapshotEntity(
      orderId: deliveryId,
      totalItems: totalItems,
      payableAmount: payableAmount,
      deliveredAt: deliveredAt,
      deliveryAddress: deliveryAddress,
      orderType: orderType,
      customerName: customerName,
      customerPhone: customerPhone,
      deliveryNote: deliveryNote,
      proofOfDelivery: proofOfDelivery,
      customerSignature: customerSignature,
    );
  }
}
