import 'package:equatable/equatable.dart';

class DueQuery extends Equatable {
  final String? dueId;

  final String? shopId;
  final String? customerId;

  const DueQuery({
    this.dueId,
    this.shopId,
    this.customerId,
  });

  @override
  List<Object?> get props => [
        dueId,
        shopId,
        customerId,
      ];
}
