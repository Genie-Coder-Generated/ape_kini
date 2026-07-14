import 'package:flutter/material.dart';
import 'package:rider/domain/entities/rider_entity.dart';
import 'package:rider/views/widgets/rider_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class RiderDetailsListBuilder extends StatelessWidget {
  const RiderDetailsListBuilder({super.key, required this.riders});

  final List<RiderEntity> riders;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<RiderEntity>(
      child: Column(
        children: riders
            .map((RiderEntity rider) => RiderDetailsListItem(rider: rider))
            .toList(),
      ),
    );
  }
}
