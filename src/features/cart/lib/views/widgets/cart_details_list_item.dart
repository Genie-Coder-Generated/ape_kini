import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/view_models/cart_selection_cubit/cart_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';

class CartDetailsListItem extends StatelessWidget {
  const CartDetailsListItem({
    super.key,
    required this.cart,
  });

  final CartEntity cart;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<CartSelectionCubit>().selectCart(cartEntity: cart),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
