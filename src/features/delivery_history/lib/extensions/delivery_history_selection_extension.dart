import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/view_models/delivery_history_selection_cubit/delivery_history_selection_cubit.dart';

extension DeliveryHistorySelectionExtension on DeliveryHistorySelectionCubit {
  DeliveryHistoryEntity? get selectedDeliveryHistory {
    final state = this.state;
    return state is DeliveryHistorySelected
        ? state.deliveryHistoryEntity
        : null;
  }
}
