import 'package:payment_ref/domain/entities/payment_ref_entity.dart';
import 'package:payment_ref/view_models/payment_ref_selection_cubit/payment_ref_selection_cubit.dart';

extension PaymentRefSelectionExtension on PaymentRefSelectionCubit {
  PaymentRefEntity? get selectedPaymentRef {
    final state = this.state;
    return state is PaymentRefSelected ? state.paymentRefEntity : null;
  }
}
