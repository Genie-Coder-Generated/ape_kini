import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:referral/domain/entities/referral_entity.dart';
import 'package:referral/applications/data/models/referral_list_query.dart';
import 'package:referral/referral.dart';

// ----- Referral List Cubit state ------
part 'referral_list_state.dart';

// Referral List Cubit
class ReferralListCubit extends Cubit<ReferralListState> {
  ReferralListCubit({required this.getStreamAllReferrals})
      : super(ReferralListInitial());

  final GetStreamAllReferrals getStreamAllReferrals;

  // -------- Load Stream Referral List --------
  void loadAllReferrals() {
    debugPrint('ReferralCubit | loadAllReferrals | ');
    getStreamAllReferrals.loadStreamData(
      params: ReferralListQuery(),
      onLoading: () => emit(ReferralListLoading()),
      onEmpty: () => emit(ReferralListEmpty()),
      onSuccess: (referralList) =>
          emit(ReferralListLoaded(referralList: referralList)),
      onFailed: (message) => emit(ReferralListLoadingFailed(message: message)),
    );
  }
}
