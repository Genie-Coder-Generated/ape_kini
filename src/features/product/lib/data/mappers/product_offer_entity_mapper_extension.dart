import 'package:product/data/models/product_offer_model.dart';
import 'package:product/domain/entities/product_offer_entity.dart';

extension ProductOfferModelToEntity on ProductOfferModel {
  ProductOfferEntity toEntity() {
    return ProductOfferEntity(
        id: id,
        minUnitsToBuy: minUnitsToBuy,
        freeUnits: freeUnits,
        startDate: startDate,
        endDate: endDate,
        productId: productId,
        productName: productName,
        productImage: productImage,
        title: title,
        description: description);
  }
}

extension ProductOfferEntityToModel on ProductOfferEntity {
  ProductOfferModel toModel() {
    return ProductOfferModel(
        id: id,
        minUnitsToBuy: minUnitsToBuy,
        freeUnits: freeUnits,
        startDate: startDate,
        endDate: endDate,
        productId: productId,
        productName: productName,
        productImage: productImage,
        title: title,
        description: description);
  }
}
