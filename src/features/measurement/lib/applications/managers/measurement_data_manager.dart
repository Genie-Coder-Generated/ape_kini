import 'package:measurement/applications/data/models/measurement_delete_data.dart';
import 'package:measurement/applications/data/models/measurement_form_data.dart';
import 'package:measurement/constants/measurement_txt_const.dart';
import 'package:measurement/domain/usecases/delete_measurement.dart';
import 'package:measurement/domain/usecases/save_measurement.dart';
import 'package:measurement/domain/usecases/update_measurement.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class MeasurementDataManager {
  final SaveMeasurement saveMeasurement;
  final UpdateMeasurement updateMeasurement;
  final DeleteMeasurement deleteMeasurement;

  MeasurementDataManager({
    required this.saveMeasurement,
    required this.updateMeasurement,
    required this.deleteMeasurement,
  });

  Future<String?> saveMeasurementInfo({
    required MeasurementFormData measurementFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveMeasurement(
      measurementFormData,
    );

    return eitherResponse.handleReport(
      successMsg: MeasurementTxtConst.measurementSavedSuccessfully,
    );
  }

  Future<void> updateMeasurementInfo({
    required MeasurementFormData measurementFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateMeasurement(
      measurementFormData,
    );

    eitherResponse.handleReport(
      successMsg: MeasurementTxtConst.measurementUpdatedSuccessfully,
    );
  }

  Future<void> deleteMeasurementInfo({
    required MeasurementDeleteData measurementDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteMeasurement(
      measurementDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: MeasurementTxtConst.measurementDeletedSuccessfully,
    );
  }
}
