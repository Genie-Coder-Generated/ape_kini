import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:rider/rider.dart';
import 'package:rider/applications/managers/rider_data_manager.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';

// Rider save list item state
part 'save_rider_list_state.dart';

// Start Rider Save List Item Cubit from here
class SaveRiderListCubit extends Cubit<SaveRiderListState> {
  SaveRiderListCubit({
    required this.riderDataManager,
  }) : super(SaveRiderListInitial());

  final RiderDataManager riderDataManager;

  Future<void> saveRiders({required List<RiderEntity> riders}) async {
    emit(RiderListSaving());

    for (var riderEntity in riders) {
      emit(RiderSaving());

      final RiderFormData riderFormData = RiderFormData(
        riderEntity: riderEntity,
      );

      riderDataManager.saveRiderInfo(riderFormData: riderFormData);
    }

    emit(RiderListSaved());
  }
}
