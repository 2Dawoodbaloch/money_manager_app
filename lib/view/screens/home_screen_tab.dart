import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';
import 'package:money_manager_app/view/widgets/income_expense_card.dart';
class HomeScreenTab extends StatelessWidget {
  const HomeScreenTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(AppDimensions.defaultSpacing),
      child: Scaffold(
        body: Column(
          children: [
            AppDimensions.space3,
            ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(12),
                child: Image.asset("assets/images/avatar.jpeg"),
              ) ,
              title: Text("Hey, Dawood!"),
              trailing: Icon(Icons.notification_add_outlined),
            ),
            AppDimensions.space,
            Row(
              children: [
                Expanded(child: IncomeExpenseCard(icon: Icons.arrow_upward,title: "Income",amount: "\$2,400.00",color: AppColors.primaryLight,radius: AppDimensions.radius,)),
                SizedBox(width: 15,),
                Expanded(child: IncomeExpenseCard(icon: Icons.arrow_downward,title: "Expense",amount: "\$-710.00",color: AppColors.accent,radius: AppDimensions.radius,)),
              ],
            ),
          ],
        )
      ),
    );
  }
}
