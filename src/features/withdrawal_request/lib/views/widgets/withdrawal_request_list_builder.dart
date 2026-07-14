import 'package:flutter/material.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:withdrawal_request/views/widgets/withdrawal_request_list_item.dart';

class WithdrawalRequestListBuilder extends StatelessWidget {
  const WithdrawalRequestListBuilder(
      {super.key, required this.withdrawalRequests});

  final List<WithdrawalRequestEntity> withdrawalRequests;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<WithdrawalRequestEntity>(
      listData: withdrawalRequests,
      child: (WithdrawalRequestEntity withdrawalRequest) =>
          WithdrawalRequestListItem(withdrawalRequest: withdrawalRequest),
    );
  }
}
