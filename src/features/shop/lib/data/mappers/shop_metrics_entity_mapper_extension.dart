import 'package:shop/data/models/shop_metrics_model.dart';
import 'package:shop/domain/entities/shop_metrics_entity.dart';

extension ShopMetricsModelToEntity on ShopMetricsModel {
  ShopMetricsEntity toEntity() {
    return ShopMetricsEntity(
        totalOrders: totalOrders,
        completedOrders: completedOrders,
        cancelledOrders: cancelledOrders,
        totalRevenue: totalRevenue,
        totalDue: totalDue,
        totalProducts: totalProducts,
        totalStaffs: totalStaffs,
        storageUsedMB: storageUsedMB,
        lastOrderAt: lastOrderAt,
        lastUpdated: lastUpdated);
  }
}

extension ShopMetricsEntityToModel on ShopMetricsEntity {
  ShopMetricsModel toModel() {
    return ShopMetricsModel(
        totalOrders: totalOrders,
        completedOrders: completedOrders,
        cancelledOrders: cancelledOrders,
        totalRevenue: totalRevenue,
        totalDue: totalDue,
        totalProducts: totalProducts,
        totalStaffs: totalStaffs,
        storageUsedMB: storageUsedMB,
        lastOrderAt: lastOrderAt,
        lastUpdated: lastUpdated);
  }
}
