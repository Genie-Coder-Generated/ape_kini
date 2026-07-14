import 'package:rider/applications/data/models/rider_delete_data.dart';
import 'package:rider/applications/data/models/rider_form_data.dart';
import 'package:rider/constants/rider_txt_const.dart';
import 'package:rider/domain/usecases/delete_rider.dart';
import 'package:rider/domain/usecases/save_rider.dart';
import 'package:rider/domain/usecases/update_rider.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class RiderDataManager {
  final SaveRider saveRider;
  final UpdateRider updateRider;
  final DeleteRider deleteRider;

  RiderDataManager({
    required this.saveRider,
    required this.updateRider,
    required this.deleteRider,
  });

  Future<String?> saveRiderInfo({
    required RiderFormData riderFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveRider(
      riderFormData,
    );

    return eitherResponse.handleReport(
      successMsg: RiderTxtConst.riderSavedSuccessfully,
    );
  }

  Future<void> updateRiderInfo({
    required RiderFormData riderFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateRider(
      riderFormData,
    );

    eitherResponse.handleReport(
      successMsg: RiderTxtConst.riderUpdatedSuccessfully,
    );
  }

  Future<void> deleteRiderInfo({
    required RiderDeleteData riderDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteRider(
      riderDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: RiderTxtConst.riderDeletedSuccessfully,
    );
  }
}
