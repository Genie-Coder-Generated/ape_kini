import 'package:customer/domain/entities/customer_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<CustomerEntity> searchCustomers({
  required List<CustomerEntity> allCustomers,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allCustomers;
  }

  return allCustomers.filter([
    (customer) => customer.id,
    (customer) => customer.imgUrl,
    (customer) => customer.name,
    (customer) => customer.email,
    (customer) => customer.phoneNumber,
    (customer) => customer.notes,
  ], query);
}
