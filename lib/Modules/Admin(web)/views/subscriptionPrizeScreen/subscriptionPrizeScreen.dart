import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class SubscriptionPrizeScreen extends StatelessWidget {
  const SubscriptionPrizeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      color: whiteFFFF,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text_Widget(
            text: 'Suscription Prize',
            fontSize: 22,
            color: black0000,
            fontweight: wt500,
          ),
          sizedBoxHT15,
          Row(
            children: [
              Expanded(
                child: OfferSection(
                  Prize: '10',
                  offerPrize: '9',
                  offerPercentage: '10',
                  itemCount: 4,
                  region: "Dubai",
                ),
              ),
              sizedBoxWT16,
              Expanded(
                child: OfferSection(
                  itemCount: 4,
                  Prize: '10',
                  offerPrize: '9',
                  offerPercentage: '10',
                  region: "Al Ain",
                ),
              ),
              sizedBoxWT16,
              Expanded(
                child: OfferSection(
                  itemCount: 4,
                  Prize: '10',
                  offerPrize: '9',
                  offerPercentage: '10',
                  region: "Sharjah",
                ),
              ),
              sizedBoxWT16,
              Expanded(
                child: OfferSection(
                  itemCount: 4,
                  Prize: '10',
                  offerPrize: '9',
                  offerPercentage: '10',
                  region: "Abu Dhabi",
                ),
              ),
              sizedBoxWT16,
              Expanded(
                child: OfferSection(
                  itemCount: 4,
                  Prize: '10',
                  offerPrize: '9',
                  offerPercentage: '10',
                  region: "Ajman",
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class OfferSection extends StatelessWidget {
  const OfferSection(
      {super.key,
      required this.region,
      required this.offerPercentage,
      required this.itemCount,
      required this.Prize,
      required this.offerPrize});
  final String region;
  final String offerPercentage;
  final String Prize;
  final String offerPrize;
  final int itemCount;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text_Widget(
          text: region,
          fontSize: 16,
          fontweight: wt400,
          color: black0000,
        ),
        sizedBoxHT16,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(11),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: whiteF4F4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Off%',
                color: grey5454,
                fontSize: 12,
                fontweight: wt400,
              ),
              Text_Widget(
                text: offerPercentage,
                color: black0000,
                fontSize: 14,
                fontweight: wt400,
              ),
            ],
          ),
        ),
        sizedBoxHT16,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(11),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: whiteF4F4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Price',
                color: grey5454,
                fontSize: 12,
                fontweight: wt400,
              ),
              Text_Widget(
                text: Prize,
                color: black0000,
                fontSize: 14,
                fontweight: wt400,
              ),
            ],
          ),
        ),
        sizedBoxHT16,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(11),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10), color: whiteF4F4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text_Widget(
                text: 'Offer Price',
                color: grey5454,
                fontSize: 12,
                fontweight: wt400,
              ),
              Text_Widget(
                text: "$offerPrize AED",
                color: black0000,
                fontSize: 14,
                fontweight: wt400,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
