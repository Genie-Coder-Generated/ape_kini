// Todo! add imports

// Form Fields & Manager imports
import 'package:product_review/config/dependency_injection/register_review_helpful_form_fields_get_it_di.dart';
import 'package:product_review/config/dependency_injection/register_review_image_form_fields_get_it_di.dart';

void registerProductReviewGetItDI() {
  // Todo! add register DB GetItDI

  // 🎯 Form Fields & Manager register
  registerReviewHelpfulFormFieldsGetItDI();
  registerReviewImageFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
}
