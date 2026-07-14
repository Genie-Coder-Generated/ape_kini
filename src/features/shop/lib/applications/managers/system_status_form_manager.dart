import 'package:shop/data/enums/shop_status.dart';

import 'package:shop/data/enums/lock_reason.dart';

import 'package:shop/domain/entities/system_status_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class SystemStatusFormManager {
  SystemStatusFormManager({
    required this.lockedAtFieldCubit,
    required this.shopStatusFieldCubit,
    required this.lockReasonFieldCubit,
  });

  // ------- Declare Fields -------

  final DateTimeCubit lockedAtFieldCubit;

  final EnumOptionCubit<ShopStatus> shopStatusFieldCubit;

  final EnumOptionCubit<LockReason> lockReasonFieldCubit;

  // ------- Getters -------

  DateTimeCubit get lockedAtCubit => lockedAtFieldCubit;

  EnumOptionCubit<ShopStatus> get shopStatusCubit => shopStatusFieldCubit;

  EnumOptionCubit<LockReason> get lockReasonCubit => lockReasonFieldCubit;

  // ------- Value getters -------

  DateTime? get lockedAt => lockedAtFieldCubit.state.value;

  ShopStatus? get shopStatus => shopStatusFieldCubit.state.selectedOption?.type;

  LockReason? get lockReason => lockReasonFieldCubit.state.selectedOption?.type;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    lockedAtFieldCubit.clear();

    shopStatusFieldCubit.unSelectOption();

    lockReasonFieldCubit.unSelectOption();

    debugPrint('SystemStatusFormManager | clear |'
        '\n lockedAt: ${lockedAtFieldCubit.state.value}'
        '\n shopStatus: ${shopStatusFieldCubit.state.selectedOption?.type?.name}'
        '\n lockReason: ${lockReasonFieldCubit.state.selectedOption?.type?.name}');
  }

  /// ------- Get SystemStatusEntity from form -------
  SystemStatusEntity? getSystemStatusEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return SystemStatusEntity(
      lockedAt: lockedAt,
      shopStatus: shopStatus,
      lockReason: lockReason,
    );
  }
}
