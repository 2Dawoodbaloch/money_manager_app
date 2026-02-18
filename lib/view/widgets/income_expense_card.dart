import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';

class IncomeExpenseCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? color;
  final String amount;
  final double? radius;
  const IncomeExpenseCard({super.key,this.radius,required this.icon,required this.title,required this.amount,this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
     decoration: BoxDecoration(
       color: color,
       borderRadius: BorderRadius.circular(radius!)
     ),
      padding: EdgeInsets.all(AppDimensions.defaultSpacing),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,  // ✅ ADD THIS
              crossAxisAlignment: CrossAxisAlignment.start, // ✅ ADD THIS
              children: [
                Text(title,style: TextStyle(fontSize: AppDimensions.fontSizeBody,fontWeight: FontWeight.w600),),
                AppDimensions.space,
                Text(amount,style: TextStyle(fontSize: AppDimensions.fontSizeHeading,fontWeight: FontWeight.w600),),
              ],

            ),
          ),
          Icon(icon)
        ],
      ),
    );
  }
}
