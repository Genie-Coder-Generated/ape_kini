import 'package:expense/data/enums/expense_category.dart';

import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:expense/constants/expense_di_keys.dart';
import 'package:expense/applications/managers/expense_form_manager.dart';

void registerExpenseFormFieldsGetItDI() {
  // 🎯 Expense Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ExpenseDIKeys.receiptUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ExpenseDIKeys.titleFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ExpenseDIKeys.descriptionFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ExpenseDIKeys.referenceIdFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: ExpenseDIKeys.amountFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ExpenseDIKeys.isVerifiedSwitchCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ExpenseDIKeys.expenseDateFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ExpenseCategory>>(
    () => EnumOptionCubit<ExpenseCategory>(),
    instanceName: ExpenseDIKeys.expenseCategoryFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentMethod>>(
    () => EnumOptionCubit<PaymentMethod>(),
    instanceName: ExpenseDIKeys.paymentMethodFieldCubit,
  );

  // 🛠 Managers
  // 📋 Expense Form Manager
  sl.registerLazySingleton<ExpenseFormManager>(
    () => ExpenseFormManager(
      receiptUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: ExpenseDIKeys.receiptUrlFieldCubit),
      titleFieldCubit:
          sl<TextFieldCubit>(instanceName: ExpenseDIKeys.titleFieldCubit),
      descriptionFieldCubit:
          sl<TextFieldCubit>(instanceName: ExpenseDIKeys.descriptionFieldCubit),
      referenceIdFieldCubit:
          sl<TextFieldCubit>(instanceName: ExpenseDIKeys.referenceIdFieldCubit),
      amountFieldCubit:
          sl<TextFieldCubit>(instanceName: ExpenseDIKeys.amountFieldCubit),
      isVerifiedSwitchCubit:
          sl<SwitchCubit>(instanceName: ExpenseDIKeys.isVerifiedSwitchCubit),
      expenseDateFieldCubit:
          sl<DateTimeCubit>(instanceName: ExpenseDIKeys.expenseDateFieldCubit),
      expenseCategoryFieldCubit: sl<EnumOptionCubit<ExpenseCategory>>(
        instanceName: ExpenseDIKeys.expenseCategoryFieldCubit,
      ),
      paymentMethodFieldCubit: sl<EnumOptionCubit<PaymentMethod>>(
        instanceName: ExpenseDIKeys.paymentMethodFieldCubit,
      ),
    ),
  );
}
