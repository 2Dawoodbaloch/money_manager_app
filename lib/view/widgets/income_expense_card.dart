import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';
import 'package:money_manager_app/view/widgets/label_text.dart';

class IncomeExpenseCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? color;
  final String amount;
  final double? radius;
  final double? fontweight;
  const IncomeExpenseCard({super.key,this.fontweight,this.radius,required this.icon,required this.title,required this.amount,this.color = AppColors.fontLight});

  @override
  Widget build(BuildContext context) {
    return Container(
     decoration: BoxDecoration(
       color: color,
       boxShadow:[
         BoxShadow(color: Colors.black12,offset: Offset.zero,spreadRadius: 3.0,blurRadius: 12),
       ] ,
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
               LabelText(text: title,color:Colors.white,fontWeight: FontWeight.w600,fontSize: AppDimensions.fontSizeBody,)
                ,AppDimensions.space,
                LabelText(text: amount,color: Colors.white,fontWeight: FontWeight.w600,fontSize: AppDimensions.fontSizeHeading,)
              ],

            ),
          ),
          Icon(icon)
        ],
      ),
    );
  }
}
