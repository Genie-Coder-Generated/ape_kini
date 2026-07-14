import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:referral/constants/referral_router_path_const.dart';

// Referral selection state class
part 'referral_selection_state.dart';

// Start Referral Selection Cubit from here
class ReferralSelectionCubit extends Cubit<ReferralSelectionState>
    implements Disposable {
  ReferralSelectionCubit() : super(ReferralSelectInitial());

  void selectReferral({required ReferralEntity referralEntity}) {
    debugPrint(
        'SelectReferralCubit | selectReferral | ${referralEntity.toString()}');
    emit(ReferralSelected(referralEntity));
  }

  void unSelectReferral() => emit(ReferralUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
