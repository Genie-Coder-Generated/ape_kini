import 'package:batch_loss/data/enums/batch_loss_reason.dart';

import 'package:batch_loss/data/enums/batch_loss_status.dart';

import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

import 'package:cross_file/cross_file.dart';

class BatchLossFormManager {
  BatchLossFormManager({
    required this.supplierImgUrlFieldCubit,
    required this.supplierPhoneFieldCubit,
    required this.quantityInBaseUnitFieldCubit,
    required this.purchaseCostFieldCubit,
    required this.refundAmountFieldCubit,
    required this.lossAmountFieldCubit,
    required this.isReturnableSwitchCubit,
    required this.expiredAtFieldCubit,
    required this.batchLossReasonFieldCubit,
    required this.batchLossStatusFieldCubit,
    required this.noteFieldCubit,
    required this.supplierNameFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit supplierImgUrlFieldCubit;

  final TextFieldCubit supplierPhoneFieldCubit;

  final TextFieldCubit quantityInBaseUnitFieldCubit;

  final TextFieldCubit purchaseCostFieldCubit;

  final TextFieldCubit refundAmountFieldCubit;

  final TextFieldCubit lossAmountFieldCubit;

  final SwitchCubit isReturnableSwitchCubit;

  final DateTimeCubit expiredAtFieldCubit;

  final EnumOptionCubit<BatchLossReason> batchLossReasonFieldCubit;

  final EnumOptionCubit<BatchLossStatus> batchLossStatusFieldCubit;

  final TextFieldCubit noteFieldCubit;

  final TextFieldCubit supplierNameFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get supplierImgUrlCubit => supplierImgUrlFieldCubit;

  TextFieldCubit get supplierPhoneCubit => supplierPhoneFieldCubit;

  TextFieldCubit get quantityInBaseUnitCubit => quantityInBaseUnitFieldCubit;

  TextFieldCubit get purchaseCostCubit => purchaseCostFieldCubit;

  TextFieldCubit get refundAmountCubit => refundAmountFieldCubit;

  TextFieldCubit get lossAmountCubit => lossAmountFieldCubit;

  SwitchCubit get isReturnableCubit => isReturnableSwitchCubit;

  DateTimeCubit get expiredAtCubit => expiredAtFieldCubit;

  EnumOptionCubit<BatchLossReason> get batchLossReasonCubit =>
      batchLossReasonFieldCubit;

  EnumOptionCubit<BatchLossStatus> get batchLossStatusCubit =>
      batchLossStatusFieldCubit;

  TextFieldCubit get noteCubit => noteFieldCubit;

  TextFieldCubit get supplierNameCubit => supplierNameFieldCubit;

  // ------- Value getters -------

  String? get supplierImgUrl => supplierImgUrlFieldCubit.state.imageUrl;
  XFile? get supplierImgUrlPickedFile =>
      supplierImgUrlFieldCubit.state.pickedFile;

  String? get supplierPhone => supplierPhoneFieldCubit.state.value;

  double? get quantityInBaseUnit =>
      quantityInBaseUnitFieldCubit.state.value?.toDouble();

  double? get purchaseCost => purchaseCostFieldCubit.state.value?.toDouble();

  double? get refundAmount => refundAmountFieldCubit.state.value?.toDouble();

  double? get lossAmount => lossAmountFieldCubit.state.value?.toDouble();

  bool? get isReturnable => isReturnableSwitchCubit.state.value;

  DateTime? get expiredAt => expiredAtFieldCubit.state.value;

  BatchLossReason? get batchLossReason =>
      batchLossReasonFieldCubit.state.selectedOption?.type;

  BatchLossStatus? get batchLossStatus =>
      batchLossStatusFieldCubit.state.selectedOption?.type;

  String? get note => noteFieldCubit.state.value;

  String? get supplierName => supplierNameFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      quantityInBaseUnitFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    supplierImgUrlFieldCubit.clear();

    supplierPhoneFieldCubit.clear();

    quantityInBaseUnitFieldCubit.clear();

    purchaseCostFieldCubit.clear();

    refundAmountFieldCubit.clear();

    lossAmountFieldCubit.clear();

    isReturnableSwitchCubit.clear();

    expiredAtFieldCubit.clear();

    batchLossReasonFieldCubit.unSelectOption();

    batchLossStatusFieldCubit.unSelectOption();

    noteFieldCubit.clear();

    supplierNameFieldCubit.clear();

    debugPrint('BatchLossFormManager | clear |'
        '\n supplierImgUrlPickedFile: ${supplierImgUrlFieldCubit.state.pickedFile?.path}'
        '\n supplierPhone: ${supplierPhoneFieldCubit.state.value}'
        '\n quantityInBaseUnit: ${quantityInBaseUnitFieldCubit.state.value}'
        '\n purchaseCost: ${purchaseCostFieldCubit.state.value}'
        '\n refundAmount: ${refundAmountFieldCubit.state.value}'
        '\n lossAmount: ${lossAmountFieldCubit.state.value}'
        '\n isReturnable: ${isReturnableSwitchCubit.state.value}'
        '\n expiredAt: ${expiredAtFieldCubit.state.value}'
        '\n batchLossReason: ${batchLossReasonFieldCubit.state.selectedOption?.type?.name}'
        '\n batchLossStatus: ${batchLossStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n note: ${noteFieldCubit.state.value}'
        '\n supplierName: ${supplierNameFieldCubit.state.value}');
  }

  /// ------- Get BatchLossEntity from form -------
  BatchLossEntity? getBatchLossEntity({
    String? batchLossId,
  }) {
    // Validation is only required if creating a new batchLoss
    final bool isCreating = batchLossId == null;

    if (!validate(isCreating: isCreating)) return null;

    return BatchLossEntity(
      id: batchLossId,
      supplierImgUrl: supplierImgUrl,
      supplierPhone: supplierPhone,
      quantityInBaseUnit: quantityInBaseUnit,
      refundAmount: refundAmount,
      isReturnable: isReturnable,
      expiredAt: expiredAt,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      batchLossReason: batchLossReason,
      batchLossStatus: batchLossStatus,
      note: note,
    );
  }
}
