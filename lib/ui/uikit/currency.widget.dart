import 'package:flutter/material.dart';
import 'package:repository_template/data/models/conversion_rate_model.dart';

class CurrencyWidget extends StatelessWidget {
  final ConversionRateModel conversionRateModel;
  const CurrencyWidget({
    super.key,
    required this.conversionRateModel,
    required conversationRate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Text(conversionRateModel.currencyCode ?? ''),
          Text(conversionRateModel.rate.toString()),
        ],
      ),
    );
  }
}
