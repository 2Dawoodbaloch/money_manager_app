import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_assets.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';
import 'package:money_manager_app/helpers/constants/user_info.dart';
import 'package:money_manager_app/view/widgets/income_expense_card.dart';
import 'package:money_manager_app/view/widgets/label_text.dart';
import 'package:money_manager_app/view/widgets/transaction_item_tile.dart';
class HomeScreenTab extends StatelessWidget {
  const HomeScreenTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppDimensions.defaultSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppDimensions.space3,
          ListTile(
            textColor: AppColors.fontDark,
            leading: ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12),
              child: Image.asset("assets/images/avatar.jpeg"),
            ) ,
            title: LabelText(text: userData.userName,textAlign: TextAlign.start,),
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
          LabelText(text: "Recent Transactions",fontWeight: FontWeight.w600,fontSize: AppDimensions.fontSizeMedium,color: Colors.black,),
          AppDimensions.space2,
          LabelText(text: "Today",fontWeight: FontWeight.w700,fontSize: AppDimensions.fontSizeHeading,color: AppColors.fontDark,),
          AppDimensions.space2,
          ...userData.transactions.map((transactions) => TransactionItemTile(transactions: transactions,fontSizeTitleItem: AppDimensions.fontSizeHeading,fontWeight: FontWeight.w600,payment: true,)),
          AppDimensions.space2,
          LabelText(text: "Yesterday"),
          AppDimensions.space2,
          ...transaction2.map((transactions) => TransactionItemTile(transactions: transactions, payment: false,fontWeight: FontWeight.w600,fontSizeTitleItem: AppDimensions.fontSizeHeading,))
        ],
      )
    );
  }
}
