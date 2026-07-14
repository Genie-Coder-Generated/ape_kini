import 'package:shop/data/models/sell_capabilities_model.dart';
import 'package:shop/domain/entities/sell_capabilities_entity.dart';

extension SellCapabilitiesModelToEntity on SellCapabilitiesModel {
  SellCapabilitiesEntity toEntity() {
    return SellCapabilitiesEntity(
        canSellRetail: canSellRetail,
        canSellWholesale: canSellWholesale,
        canSupply: canSupply);
  }
}

extension SellCapabilitiesEntityToModel on SellCapabilitiesEntity {
  SellCapabilitiesModel toModel() {
    return SellCapabilitiesModel(
        canSellRetail: canSellRetail,
        canSellWholesale: canSellWholesale,
        canSupply: canSupply);
  }
}
