import 'package:shift/data/enums/shift_status.dart';

import 'package:shift/domain/entities/shift_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class ShiftFormManager {
  ShiftFormManager({
    required this.zoneFieldCubit,
    required this.totalDeliveriesFieldCubit,
    required this.totalEarningsFieldCubit,
    required this.totalHoursFieldCubit,
    required this.shiftDateFieldCubit,
    required this.startTimeFieldCubit,
    required this.endTimeFieldCubit,
    required this.statusFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit zoneFieldCubit;

  final TextFieldCubit totalDeliveriesFieldCubit;

  final TextFieldCubit totalEarningsFieldCubit;

  final TextFieldCubit totalHoursFieldCubit;

  final DateTimeCubit shiftDateFieldCubit;

  final DateTimeCubit startTimeFieldCubit;

  final DateTimeCubit endTimeFieldCubit;

  final EnumOptionCubit<ShiftStatus> statusFieldCubit;

  // ------- Getters -------

  TextFieldCubit get zoneCubit => zoneFieldCubit;

  TextFieldCubit get totalDeliveriesCubit => totalDeliveriesFieldCubit;

  TextFieldCubit get totalEarningsCubit => totalEarningsFieldCubit;

  TextFieldCubit get totalHoursCubit => totalHoursFieldCubit;

  DateTimeCubit get shiftDateCubit => shiftDateFieldCubit;

  DateTimeCubit get startTimeCubit => startTimeFieldCubit;

  DateTimeCubit get endTimeCubit => endTimeFieldCubit;

  EnumOptionCubit<ShiftStatus> get statusCubit => statusFieldCubit;

  // ------- Value getters -------

  String? get zone => zoneFieldCubit.state.value;

  int? get totalDeliveries => totalDeliveriesFieldCubit.state.value?.toInt();

  double? get totalEarnings => totalEarningsFieldCubit.state.value?.toDouble();

  double? get totalHours => totalHoursFieldCubit.state.value?.toDouble();

  DateTime? get shiftDate => shiftDateFieldCubit.state.value;

  DateTime? get startTime => startTimeFieldCubit.state.value;

  DateTime? get endTime => endTimeFieldCubit.state.value;

  ShiftStatus? get status => statusFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    zoneFieldCubit.clear();

    totalDeliveriesFieldCubit.clear();

    totalEarningsFieldCubit.clear();

    totalHoursFieldCubit.clear();

    shiftDateFieldCubit.clear();

    startTimeFieldCubit.clear();

    endTimeFieldCubit.clear();

    statusFieldCubit.unSelectOption();

    debugPrint('ShiftFormManager | clear |'
        '\n zone: ${zoneFieldCubit.state.value}'
        '\n totalDeliveries: ${totalDeliveriesFieldCubit.state.value}'
        '\n totalEarnings: ${totalEarningsFieldCubit.state.value}'
        '\n totalHours: ${totalHoursFieldCubit.state.value}'
        '\n shiftDate: ${shiftDateFieldCubit.state.value}'
        '\n startTime: ${startTimeFieldCubit.state.value}'
        '\n endTime: ${endTimeFieldCubit.state.value}'
        '\n status: ${statusFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get ShiftEntity from form -------
  ShiftEntity? getShiftEntity({
    String? shiftId,
  }) {
    // Validation is only required if creating a new shift
    final bool isCreating = shiftId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ShiftEntity(
      id: shiftId,
      zone: zone,
      totalDeliveries: totalDeliveries,
      totalEarnings: totalEarnings,
      totalHours: totalHours,
      shiftDate: shiftDate,
      startTime: startTime,
      endTime: endTime,
      createdAt: isCreating ? DateTime.now() : null,
      status: status,
    );
  }
}
