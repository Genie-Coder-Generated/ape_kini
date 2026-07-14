import 'package:equatable/equatable.dart';
import 'package:shop/domain/entities/shop_entity.dart';

class ShopFormData extends Equatable {
  final ShopEntity shopEntity;

  const ShopFormData({
    required this.shopEntity,
  });

  @override
  List<Object?> get props => [
        shopEntity,
      ];
}
