import 'package:selling_unit_revenue/data/models/selling_unit_revenue_model.dart';
import 'package:selling_unit_revenue/domain/entities/selling_unit_revenue_entity.dart';

extension SellingUnitRevenueModelToEntity on SellingUnitRevenueModel {
  SellingUnitRevenueEntity toEntity() {
    return SellingUnitRevenueEntity(
        sellingUnitId: sellingUnitId,
        id: id,
        quantitySold: quantitySold,
        revenue: revenue,
        profit: profit,
        date: date);
  }
}

extension SellingUnitRevenueEntityToModel on SellingUnitRevenueEntity {
  SellingUnitRevenueModel toModel() {
    return SellingUnitRevenueModel(
        sellingUnitId: sellingUnitId,
        id: id,
        quantitySold: quantitySold,
        revenue: revenue,
        profit: profit,
        date: date);
  }
}
