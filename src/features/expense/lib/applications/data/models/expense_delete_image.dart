import 'package:equatable/equatable.dart';

class ExpenseDeleteImage extends Equatable {
  final String? expenseId;

  final String shopId;
  final String branchId;

  final String? imgUrl;

  const ExpenseDeleteImage(
      {this.expenseId,
      required this.shopId,
      required this.branchId,
      this.imgUrl});

  @override
  List<Object?> get props => [expenseId, shopId, branchId, imgUrl];
}
