import 'package:flutter/material.dart';

import '../../data/model/order_model.dart';
import '../../../../../core/constants/colors.dart';

import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/l10n/data_translator.dart';

class OrderCards extends StatelessWidget {
  final List<OrderModel> orders;

  const OrderCards({super.key, required this.orders});

  @override
  Widget build(BuildContext context) {
    // Check if there are no orders
    if (orders.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Text(
            context.l10n.noOrdersYet,
            style: TextStyle(
              color: context.appPalette.dimGray,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      );
    }

    // Display order cards
    return Column(
      children: orders.map((order) {
        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: context.appPalette.seaShell,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: context.appPalette.cream),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: context.appPalette.cream,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      DataTranslator.status(order.status),
                      style: TextStyle(
                        color: context.appPalette.darkTeal,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    order.id,
                    style: TextStyle(
                      color: context.appPalette.dimGray,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Text(
                DataTranslator.name(order.notes),
                style: TextStyle(
                  color: context.appPalette.darkTeal,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 7),

              // Text(
              //   order.details,
              //   style: TextStyle(
              //     color: context.appPalette.boxshadowcolor,
              //     fontSize: 10,
              //   ),
              // ),

              // const SizedBox(height: 7),

              // Text(
              //   order.date,
              //   style: TextStyle(
              //     color: context.appPalette.dimGray,
              //     fontSize: 10,
              //   ),
              // ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
