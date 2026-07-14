import 'package:equatable/equatable.dart';

class ShopQuery extends Equatable {
  final String? shopId;

  const ShopQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
