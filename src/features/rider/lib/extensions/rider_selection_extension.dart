import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';

extension RiderSelectionExtension on RiderSelectionCubit {
  RiderEntity? get selectedRider {
    final state = this.state;
    return state is RiderSelected ? state.riderEntity : null;
  }
}
