import 'package:revenue/domain/entities/revenue_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<RevenueEntity> searchRevenues({
  required List<RevenueEntity> allRevenues,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allRevenues;
  }

  return allRevenues.filter([
    (revenue) => revenue.id,
  ], query);
}
