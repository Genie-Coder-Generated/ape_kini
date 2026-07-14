import 'package:delivery_address/domain/entities/delivery_address_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<DeliveryAddressEntity> searchDeliveryAddresss({
  required List<DeliveryAddressEntity> allDeliveryAddresss,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allDeliveryAddresss;
  }

  return allDeliveryAddresss.filter([
    (deliveryAddress) => deliveryAddress.id,
    (deliveryAddress) => deliveryAddress.label,
  ], query);
}
