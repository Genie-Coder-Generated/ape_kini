import 'package:flutter/material.dart';
import 'package:batch_loss/domain/entities/batch_loss_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:batch_loss/views/widgets/batch_loss_list_item.dart';

class BatchLossListBuilder extends StatelessWidget {
  const BatchLossListBuilder({super.key, required this.batchLosss});

  final List<BatchLossEntity> batchLosss;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<BatchLossEntity>(
      listData: batchLosss,
      child: (BatchLossEntity batchLoss) =>
          BatchLossListItem(batchLoss: batchLoss),
    );
  }
}
