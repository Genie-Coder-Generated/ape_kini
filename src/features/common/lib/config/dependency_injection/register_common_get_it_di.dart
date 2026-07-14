// Todo! add imports

// Form Fields & Manager imports
import 'package:common/config/dependency_injection/register_profile_form_fields_get_it_di.dart';
import 'package:common/config/dependency_injection/register_address_form_fields_get_it_di.dart';

void registerCommonGetItDI() {
  // Todo! add register DB GetItDI

  // 🎯 Form Fields & Manager register
  registerProfileFormFieldsGetItDI();
  registerAddressFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
}
