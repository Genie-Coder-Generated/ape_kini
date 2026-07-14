// Todo! add imports

// Form Fields & Manager imports
import 'package:supplier/config/dependency_injection/register_supplier_bank_account_form_fields_get_it_di.dart';
import 'package:supplier/config/dependency_injection/register_supplier_contact_form_fields_get_it_di.dart';
import 'package:supplier/config/dependency_injection/register_supplier_form_fields_get_it_di.dart';

void registerSupplierGetItDI() {
  // Todo! add register DB GetItDI

  // 🎯 Form Fields & Manager register
  registerSupplierBankAccountFormFieldsGetItDI();
  registerSupplierContactFormFieldsGetItDI();
  registerSupplierFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
}
