import 'package:salary/domain/entities/salary_entity.dart';
import 'package:salary/view_models/salary_selection_cubit/salary_selection_cubit.dart';

extension SalarySelectionExtension on SalarySelectionCubit {
  SalaryEntity? get selectedSalary {
    final state = this.state;
    return state is SalarySelected ? state.salaryEntity : null;
  }
}
