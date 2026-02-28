import 'dart:math';

import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_assets.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';
import 'package:money_manager_app/helpers/constants/user_info.dart';
class TransactionItemTile extends StatelessWidget {
  final Transactions transactions;
  // Required parameters
  // final String title;
  // final String subtitle;
  // final String amount;
  final bool payment;
  // final String date;
  // final String assetPath;  // Optional - if null, show first letter
  // final Color? leadingColor;
  // final bool isIncome;// true for green, false for red
  // final BorderRadiusGeometry? radius;
  //
  //
  //
  // // Optional parameters
  final double? fontSizeTitleItem;
  // final Color? backgroundColor;
  // final EdgeInsets? padding;
  // final Color? color;
  final FontWeight? fontWeight;

  const TransactionItemTile({
    super.key,
    required this.transactions,
    // required this.title,
    this.fontWeight,
    // required this.subtitle,
    // required this.amount,
    // required this.date,
    // required this.assetPath,
    // required this.isIncome,
    required this.payment,
    // this.backgroundColor,
    // this.radius,
    // this.color,
    // this.leadingColor,
    // this.padding,
    this.fontSizeTitleItem,
  });

  @override
  Widget build(BuildContext context) {
    String getSign(TransactionType type) {
      switch(type) {
        case TransactionType.inflow :
          return "+";
        case TransactionType.outflow :
          return "-";
      }
    }
    
    Color getRandomBGColor (){
      return Color(Random().nextInt(0xFF000000));
    }


    return  Container(
        margin: EdgeInsets.symmetric(vertical:  AppDimensions.defaultSpacing/2),
      padding:  EdgeInsets.all(AppDimensions.defaultSpacing/2),
      decoration: BoxDecoration(
        color:  AppColors.background,
        borderRadius:  BorderRadius.all(Radius.circular(AppDimensions.defaultRadius)),
        boxShadow: [
          BoxShadow(color: Colors.black12,offset: Offset.zero,spreadRadius: 3.0,blurRadius: 12),
        ],
      ),
      child: ListTile(
        leading: Container(
          padding: EdgeInsets.all(AppDimensions.defaultSpacing/2),
          decoration: BoxDecoration(
            color: getRandomBGColor(),
            borderRadius:  BorderRadius.all(Radius.circular(AppDimensions.defaultRadius))
          ),
          child: Image(
              image: AssetImage(transactions.itemImage)),
        ),
        title: Text(transactions.itemCategoryName,style: TextStyle(fontSize: fontSizeTitleItem,fontWeight: fontWeight),),
        subtitle: Text(transactions.itemName),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text("${ getSign(transactions.transactionType)  + transactions.amount}",
              style: TextStyle(
                  fontSize:  fontSizeTitleItem,
                  fontWeight: fontWeight,
                  color: transactions.transactionType == TransactionType.inflow ? Colors.green : Colors.red ),),
            Text(transactions.date)
          ],
        ),
      ),
    );
  }
}
