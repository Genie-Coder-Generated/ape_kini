import 'package:shop/domain/entities/sell_capabilities_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class SellCapabilitiesFormManager {
  SellCapabilitiesFormManager({
    required this.canSellRetailSwitchCubit,
    required this.canSellWholesaleSwitchCubit,
    required this.canSupplySwitchCubit,
  });

  // ------- Declare Fields -------

  final SwitchCubit canSellRetailSwitchCubit;

  final SwitchCubit canSellWholesaleSwitchCubit;

  final SwitchCubit canSupplySwitchCubit;

  // ------- Getters -------

  SwitchCubit get canSellRetailCubit => canSellRetailSwitchCubit;

  SwitchCubit get canSellWholesaleCubit => canSellWholesaleSwitchCubit;

  SwitchCubit get canSupplyCubit => canSupplySwitchCubit;

  // ------- Value getters -------

  bool? get canSellRetail => canSellRetailSwitchCubit.state.value;

  bool? get canSellWholesale => canSellWholesaleSwitchCubit.state.value;

  bool? get canSupply => canSupplySwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    canSellRetailSwitchCubit.clear();

    canSellWholesaleSwitchCubit.clear();

    canSupplySwitchCubit.clear();

    debugPrint('SellCapabilitiesFormManager | clear |'
        '\n canSellRetail: ${canSellRetailSwitchCubit.state.value}'
        '\n canSellWholesale: ${canSellWholesaleSwitchCubit.state.value}'
        '\n canSupply: ${canSupplySwitchCubit.state.value}');
  }

  /// ------- Get SellCapabilitiesEntity from form -------
  SellCapabilitiesEntity? getSellCapabilitiesEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SellCapabilitiesEntity(
      canSellRetail: canSellRetail,
      canSellWholesale: canSellWholesale,
      canSupply: canSupply,
    );
  }
}
