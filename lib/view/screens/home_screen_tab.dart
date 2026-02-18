import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';
import 'package:money_manager_app/view/widgets/income_expense_card.dart';
import 'package:money_manager_app/view/widgets/label_text.dart';
class HomeScreenTab extends StatelessWidget {
  const HomeScreenTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppDimensions.defaultSpacing),
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppDimensions.space3,
            ListTile(
              textColor: AppColors.fontDark,
              leading: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.asset("assets/images/avatar.jpeg"),
              ) ,
              title: LabelText(text: "Hey, Dawood!",textAlign: TextAlign.start,),
              trailing: Icon(Icons.notification_add_outlined),
            ),
            AppDimensions.space2,
            Center(
              child: Column(
                children: [
                LabelText(text: "\$4,586.00",fontSize: AppDimensions.fontSizeLarge,fontWeight: FontWeight.w600,),
                  AppDimensions.space,
                  LabelText(text: "Total Balance",),
                ],
              ),
            ),
            AppDimensions.space2,
            Row(
              children: [
                Expanded(child: IncomeExpenseCard(icon: Icons.arrow_upward,title: "Income",amount: "\$2,400.00",color: AppColors.primaryDark,radius: AppDimensions.radius,)),
                SizedBox(width: 15,),
                Expanded(child: IncomeExpenseCard(icon: Icons.arrow_downward,title: "Expense",amount: "\$-710.00",color: AppColors.accent,radius: AppDimensions.radius,)),
              ],
            ),
            AppDimensions.space2,
            LabelText(text: "Recent Transactions",fontWeight: FontWeight.w700,fontSize: AppDimensions.fontSizeMedium,color: Colors.black,),
            AppDimensions.space,
            LabelText(text: "Today",fontWeight: FontWeight.w700,fontSize: AppDimensions.fontSizeHeading,color: AppColors.fontDark,),

          ],
        )
      ),
    );
  }
}
