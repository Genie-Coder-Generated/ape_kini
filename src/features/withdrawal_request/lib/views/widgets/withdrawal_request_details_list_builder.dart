import 'package:flutter/material.dart';
import 'package:withdrawal_request/domain/entities/withdrawal_request_entity.dart';
import 'package:withdrawal_request/views/widgets/withdrawal_request_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class WithdrawalRequestDetailsListBuilder extends StatelessWidget {
  const WithdrawalRequestDetailsListBuilder(
      {super.key, required this.withdrawalRequests});

  final List<WithdrawalRequestEntity> withdrawalRequests;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<
        WithdrawalRequestEntity>(
      child: Column(
        children: withdrawalRequests
            .map((WithdrawalRequestEntity withdrawalRequest) =>
                WithdrawalRequestDetailsListItem(
                    withdrawalRequest: withdrawalRequest))
            .toList(),
      ),
    );
  }
}
