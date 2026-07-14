import 'package:equatable/equatable.dart';

class CashDeleteData extends Equatable {
  final String cashId;

  final String shopId;
  final String branchId;
  final String? imgUrl;

  const CashDeleteData(
      {required this.cashId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [cashId, shopId, branchId, imgUrl];
}
