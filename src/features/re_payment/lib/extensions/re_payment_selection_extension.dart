import 'package:re_payment/domain/entities/re_payment_entity.dart';
import 'package:re_payment/view_models/re_payment_selection_cubit/re_payment_selection_cubit.dart';

extension RePaymentSelectionExtension on RePaymentSelectionCubit {
  RePaymentEntity? get selectedRePayment {
    final state = this.state;
    return state is RePaymentSelected ? state.rePaymentEntity : null;
  }
}
