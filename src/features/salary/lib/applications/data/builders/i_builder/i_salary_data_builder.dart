import 'package:salary/applications/data/models/salary_delete_data.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';
import 'package:salary/domain/entities/salary_entity.dart';

abstract class ISalaryDataBuilder {
  /// Builds form data for saving or updating
  SalaryFormData? buildFormData({
    required SalaryEntity? salaryEntity,
    required String? shopId,
    required String? staffId,
  });

  /// Builds delete request data
  SalaryDeleteData? buildDeleteData({
    required String? salaryId,
    required String? shopId,
    required String? staffId,
  });
}
