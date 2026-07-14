import 'package:payment/domain/entities/payment_entity.dart';
import 'package:payment/view_models/payment_selection_cubit/payment_selection_cubit.dart';

extension PaymentSelectionExtension on PaymentSelectionCubit {
  PaymentEntity? get selectedPayment {
    final state = this.state;
    return state is PaymentSelected ? state.paymentEntity : null;
  }
}
