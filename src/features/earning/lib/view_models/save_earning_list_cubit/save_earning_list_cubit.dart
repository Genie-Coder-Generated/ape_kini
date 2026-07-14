import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:earning/earning.dart';
import 'package:earning/applications/managers/earning_data_manager.dart';
import 'package:earning/domain/entities/earning_entity.dart';
import 'package:earning/applications/data/models/earning_form_data.dart';

import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';

// Earning save list item state
part 'save_earning_list_state.dart';

// Start Earning Save List Item Cubit from here
class SaveEarningListCubit extends Cubit<SaveEarningListState> {
  SaveEarningListCubit({
    required this.earningDataManager,
    required this.riderSelectionCubit,
  }) : super(SaveEarningListInitial());

  final RiderSelectionCubit riderSelectionCubit;

  final EarningDataManager earningDataManager;

  Future<void> saveEarnings({required List<EarningEntity> earnings}) async {
    emit(EarningListSaving());

    final String? riderId = riderSelectionCubit.selectedRider?.id;

    if (riderId == null || riderId.isEmpty) {
      emit(EarningSubmissionFailed(message: 'Selection Data not Found'));
      return;
    }

    for (var earningEntity in earnings) {
      emit(EarningSaving());

      final EarningFormData earningFormData = EarningFormData(
        earningEntity: earningEntity,
        riderId: riderId,
      );

      earningDataManager.saveEarningInfo(earningFormData: earningFormData);
    }

    emit(EarningListSaved());
  }
}
