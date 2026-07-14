import 'package:equatable/equatable.dart';

class PaymentRefListQuery extends Equatable {
  final String? shopId;

  const PaymentRefListQuery({
    this.shopId,
  });

  @override
  List<Object?> get props => [
        shopId,
      ];
}
