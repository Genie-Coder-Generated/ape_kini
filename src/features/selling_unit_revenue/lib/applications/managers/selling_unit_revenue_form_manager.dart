import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:data_parser/data_parser.dart';

class SellingUnitRevenueFormManager {
  SellingUnitRevenueFormManager({
    required this.quantitySoldFieldCubit,
    required this.revenueFieldCubit,
    required this.profitFieldCubit,
    required this.dateFieldCubit,
  });

  // ------- Declare Fields -------

  final TextFieldCubit quantitySoldFieldCubit;

  final TextFieldCubit revenueFieldCubit;

  final TextFieldCubit profitFieldCubit;

  final DateTimeCubit dateFieldCubit;

  // ------- Getters -------

  TextFieldCubit get quantitySoldCubit => quantitySoldFieldCubit;

  TextFieldCubit get revenueCubit => revenueFieldCubit;

  TextFieldCubit get profitCubit => profitFieldCubit;

  DateTimeCubit get dateCubit => dateFieldCubit;

  // ------- Value getters -------

  double? get quantitySold => quantitySoldFieldCubit.state.value?.toDouble();

  double? get revenue => revenueFieldCubit.state.value?.toDouble();

  double? get profit => profitFieldCubit.state.value?.toDouble();

  DateTime? get date => dateFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      quantitySoldFieldCubit.validate(force: isCreating),
      revenueFieldCubit.validate(force: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    quantitySoldFieldCubit.clear();

    revenueFieldCubit.clear();

    profitFieldCubit.clear();

    dateFieldCubit.clear();

    debugPrint('SellingUnitRevenueFormManager | clear |'
        '\n quantitySold: ${quantitySoldFieldCubit.state.value}'
        '\n revenue: ${revenueFieldCubit.state.value}'
        '\n profit: ${profitFieldCubit.state.value}'
        '\n date: ${dateFieldCubit.state.value}');
  }

  /// ------- Get SellingUnitRevenueEntity from form -------
  SellingUnitRevenueEntity? getSellingUnitRevenueEntity({
    String? sellingUnitRevenueId,
  }) {
    // Validation is only required if creating a new sellingUnitRevenue
    final bool isCreating = sellingUnitRevenueId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SellingUnitRevenueEntity(
      id: sellingUnitRevenueId,
      date: date,
    );
  }
}
