import 'package:delivery/data/enums/delivered_by_type.dart';

import 'package:delivery/data/enums/delivery_status.dart';

import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class DeliveryFormManager {
  DeliveryFormManager({
    required this.proofOfDeliveryImgUrlFieldCubit,
    required this.customerSignatureImgUrlFieldCubit,
    required this.deliveryFeeFieldCubit,
    required this.riderCommissionFieldCubit,
    required this.totalPriceFieldCubit,
    required this.deliveredByTypeFieldCubit,
    required this.deliveryStatusFieldCubit,
    required this.deliveryNotesFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit proofOfDeliveryImgUrlFieldCubit;

  final ImageFieldCubit customerSignatureImgUrlFieldCubit;

  final TextFieldCubit deliveryFeeFieldCubit;

  final TextFieldCubit riderCommissionFieldCubit;

  final TextFieldCubit totalPriceFieldCubit;

  final EnumOptionCubit<DeliveredByType> deliveredByTypeFieldCubit;

  final EnumOptionCubit<DeliveryStatus> deliveryStatusFieldCubit;

  final TextFieldCubit deliveryNotesFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get proofOfDeliveryImgUrlCubit =>
      proofOfDeliveryImgUrlFieldCubit;

  ImageFieldCubit get customerSignatureImgUrlCubit =>
      customerSignatureImgUrlFieldCubit;

  TextFieldCubit get deliveryFeeCubit => deliveryFeeFieldCubit;

  TextFieldCubit get riderCommissionCubit => riderCommissionFieldCubit;

  TextFieldCubit get totalPriceCubit => totalPriceFieldCubit;

  EnumOptionCubit<DeliveredByType> get deliveredByTypeCubit =>
      deliveredByTypeFieldCubit;

  EnumOptionCubit<DeliveryStatus> get deliveryStatusCubit =>
      deliveryStatusFieldCubit;

  TextFieldCubit get deliveryNotesCubit => deliveryNotesFieldCubit;

  // ------- Value getters -------

  String? get proofOfDeliveryImgUrl =>
      proofOfDeliveryImgUrlFieldCubit.state.imageUrl;
  XFile? get proofOfDeliveryImgUrlPickedFile =>
      proofOfDeliveryImgUrlFieldCubit.state.pickedFile;

  String? get customerSignatureImgUrl =>
      customerSignatureImgUrlFieldCubit.state.imageUrl;
  XFile? get customerSignatureImgUrlPickedFile =>
      customerSignatureImgUrlFieldCubit.state.pickedFile;

  double? get deliveryFee => deliveryFeeFieldCubit.state.value?.toDouble();

  double? get riderCommission =>
      riderCommissionFieldCubit.state.value?.toDouble();

  double? get totalPrice => totalPriceFieldCubit.state.value?.toDouble();

  DeliveredByType? get deliveredByType =>
      deliveredByTypeFieldCubit.state.selectedOption?.type;

  DeliveryStatus? get deliveryStatus =>
      deliveryStatusFieldCubit.state.selectedOption?.type;

  String? get deliveryNotes => deliveryNotesFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    proofOfDeliveryImgUrlFieldCubit.clear();

    customerSignatureImgUrlFieldCubit.clear();

    deliveryFeeFieldCubit.clear();

    riderCommissionFieldCubit.clear();

    totalPriceFieldCubit.clear();

    deliveredByTypeFieldCubit.unSelectOption();

    deliveryStatusFieldCubit.unSelectOption();

    deliveryNotesFieldCubit.clear();

    debugPrint('DeliveryFormManager | clear |'
        '\n proofOfDeliveryImgUrlPickedFile: ${proofOfDeliveryImgUrlFieldCubit.state.pickedFile?.path}'
        '\n customerSignatureImgUrlPickedFile: ${customerSignatureImgUrlFieldCubit.state.pickedFile?.path}'
        '\n deliveryFee: ${deliveryFeeFieldCubit.state.value}'
        '\n riderCommission: ${riderCommissionFieldCubit.state.value}'
        '\n totalPrice: ${totalPriceFieldCubit.state.value}'
        '\n deliveredByType: ${deliveredByTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n deliveryStatus: ${deliveryStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n deliveryNotes: ${deliveryNotesFieldCubit.state.value}');
  }

  /// ------- Get DeliveryEntity from form -------
  DeliveryEntity? getDeliveryEntity({
    String? deliveryId,
  }) {
    // Validation is only required if creating a new delivery
    final bool isCreating = deliveryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DeliveryEntity(
      id: deliveryId,
      proofOfDeliveryImgUrl: proofOfDeliveryImgUrl,
      customerSignatureImgUrl: customerSignatureImgUrl,
      deliveryFee: deliveryFee,
      riderCommission: riderCommission,
      totalPrice: totalPrice,
      assignedAt: isCreating ? DateTime.now() : null,
      pickedAt: DateTime.now(),
      completedAt: DateTime.now(),
      deliveredByType: deliveredByType,
      deliveryNotes: deliveryNotes,
    );
  }
}
