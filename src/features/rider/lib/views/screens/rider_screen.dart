import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:rider/views/widgets/create_rider_float_btn.dart';

import 'package:rider/views/widgets/rider_app_bar.dart';

import 'package:rider/views/widgets/rider_list_loader.dart';

class RiderScreen extends StatelessWidget {
  const RiderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const RiderAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const RiderListLoader(),
      ),
      floatingActionButton: const CreateRiderFloatBtn(),
    );
  }
}
