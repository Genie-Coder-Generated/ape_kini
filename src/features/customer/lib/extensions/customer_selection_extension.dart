import 'package:customer/domain/entities/customer_entity.dart';
import 'package:customer/view_models/customer_selection_cubit/customer_selection_cubit.dart';

extension CustomerSelectionExtension on CustomerSelectionCubit {
  CustomerEntity? get selectedCustomer {
    final state = this.state;
    return state is CustomerSelected ? state.customerEntity : null;
  }
}
