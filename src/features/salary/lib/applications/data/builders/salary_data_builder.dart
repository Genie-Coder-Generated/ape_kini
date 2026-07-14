import 'package:salary/applications/data/models/salary_delete_data.dart';
import 'package:salary/applications/data/models/salary_form_data.dart';
import 'package:salary/domain/entities/salary_entity.dart';

import 'i_builder/i_salary_data_builder.dart';

class SalaryDataBuilder implements ISalaryDataBuilder {
  const SalaryDataBuilder();

  @override
  SalaryFormData? buildFormData({
    required SalaryEntity? salaryEntity,
    required String? shopId,
    required String? staffId,
  }) {
    if (salaryEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        staffId == null ||
        staffId.isEmpty) {
      return null;
    }

    return SalaryFormData(
      salaryEntity: salaryEntity,
      shopId: shopId,
      staffId: staffId,
    );
  }

  @override
  SalaryDeleteData? buildDeleteData({
    required String? salaryId,
    required String? shopId,
    required String? staffId,
  }) {
    if (salaryId == null ||
        shopId == null ||
        shopId.isEmpty ||
        staffId == null ||
        staffId.isEmpty) {
      return null;
    }

    return SalaryDeleteData(
      salaryId: salaryId,
      shopId: shopId,
      staffId: staffId,
    );
  }
}
