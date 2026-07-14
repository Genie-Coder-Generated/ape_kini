import 'package:equatable/equatable.dart';

class CustomerQuery extends Equatable {
  final String? customerId;

  final String? shopId;

  const CustomerQuery({
    this.customerId,
    this.shopId,
  });

  @override
  List<Object?> get props => [
        customerId,
        shopId,
      ];
}
