import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/view_models/delivery_selection_cubit/delivery_selection_cubit.dart';

extension DeliverySelectionExtension on DeliverySelectionCubit {
  DeliveryEntity? get selectedDelivery {
    final state = this.state;
    return state is DeliverySelected ? state.deliveryEntity : null;
  }
}
