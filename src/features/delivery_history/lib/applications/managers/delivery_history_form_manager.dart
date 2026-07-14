import 'package:delivery_history/data/enums/delivery_outcome.dart';

import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:data_parser/data_parser.dart';

class DeliveryHistoryFormManager {
  DeliveryHistoryFormManager({
    required this.deliveryFeeFieldCubit,
    required this.tipAmountFieldCubit,
    required this.distanceKmFieldCubit,
    required this.pickedUpAtFieldCubit,
    required this.deliveredAtFieldCubit,
    required this.deliveryOutcomeFieldCubit,
    required this.notesFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit deliveryFeeFieldCubit;

  final TextFieldCubit tipAmountFieldCubit;

  final TextFieldCubit distanceKmFieldCubit;

  final DateTimeCubit pickedUpAtFieldCubit;

  final DateTimeCubit deliveredAtFieldCubit;

  final EnumOptionCubit<DeliveryOutcome> deliveryOutcomeFieldCubit;

  final TextFieldCubit notesFieldCubit;

  // ------- Getters -------

  TextFieldCubit get deliveryFeeCubit => deliveryFeeFieldCubit;

  TextFieldCubit get tipAmountCubit => tipAmountFieldCubit;

  TextFieldCubit get distanceKmCubit => distanceKmFieldCubit;

  DateTimeCubit get pickedUpAtCubit => pickedUpAtFieldCubit;

  DateTimeCubit get deliveredAtCubit => deliveredAtFieldCubit;

  EnumOptionCubit<DeliveryOutcome> get deliveryOutcomeCubit =>
      deliveryOutcomeFieldCubit;

  TextFieldCubit get notesCubit => notesFieldCubit;

  // ------- Value getters -------

  double? get deliveryFee => deliveryFeeFieldCubit.state.value?.toDouble();

  double? get tipAmount => tipAmountFieldCubit.state.value?.toDouble();

  double? get distanceKm => distanceKmFieldCubit.state.value?.toDouble();

  DateTime? get pickedUpAt => pickedUpAtFieldCubit.state.value;

  DateTime? get deliveredAt => deliveredAtFieldCubit.state.value;

  DeliveryOutcome? get deliveryOutcome =>
      deliveryOutcomeFieldCubit.state.selectedOption?.type;

  String? get notes => notesFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    deliveryFeeFieldCubit.clear();

    tipAmountFieldCubit.clear();

    distanceKmFieldCubit.clear();

    pickedUpAtFieldCubit.clear();

    deliveredAtFieldCubit.clear();

    deliveryOutcomeFieldCubit.unSelectOption();

    notesFieldCubit.clear();

    debugPrint('DeliveryHistoryFormManager | clear |'
        '\n deliveryFee: ${deliveryFeeFieldCubit.state.value}'
        '\n tipAmount: ${tipAmountFieldCubit.state.value}'
        '\n distanceKm: ${distanceKmFieldCubit.state.value}'
        '\n pickedUpAt: ${pickedUpAtFieldCubit.state.value}'
        '\n deliveredAt: ${deliveredAtFieldCubit.state.value}'
        '\n deliveryOutcome: ${deliveryOutcomeFieldCubit.state.selectedOption?.type?.name}'
        '\n notes: ${notesFieldCubit.state.value}');
  }

  /// ------- Get DeliveryHistoryEntity from form -------
  DeliveryHistoryEntity? getDeliveryHistoryEntity({
    String? deliveryHistoryId,
  }) {
    // Validation is only required if creating a new deliveryHistory
    final bool isCreating = deliveryHistoryId == null;

    if (!validate(isCreating: isCreating)) return null;

    return DeliveryHistoryEntity(
      id: deliveryHistoryId,
      deliveryFee: deliveryFee,
      tipAmount: tipAmount,
      distanceKm: distanceKm,
      pickedUpAt: pickedUpAt,
      deliveredAt: deliveredAt,
      createdAt: isCreating ? DateTime.now() : null,
      deliveryOutcome: deliveryOutcome,
      notes: notes,
    );
  }
}
