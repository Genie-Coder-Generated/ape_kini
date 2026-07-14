import 'package:flutter/material.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:batch_loss/views/widgets/batch_loss_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class BatchLossDetailsListBuilder extends StatelessWidget {
  const BatchLossDetailsListBuilder({super.key, required this.batchLosss});

  final List<BatchLossEntity> batchLosss;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<BatchLossEntity>(
      child: Column(
        children: batchLosss
            .map((BatchLossEntity batchLoss) =>
                BatchLossDetailsListItem(batchLoss: batchLoss))
            .toList(),
      ),
    );
  }
}
