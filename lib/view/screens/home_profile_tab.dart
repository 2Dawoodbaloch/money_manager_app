import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_assets.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/helpers/constants/app_dims.dart';
import 'package:money_manager_app/view/screens/general_account_info_tile.dart';
import 'package:money_manager_app/view/screens/profile_account_info_tile.dart';
import 'package:money_manager_app/view/widgets/label_text.dart';
class HomeProfileTab extends StatelessWidget {
  const HomeProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        leading: Icon(Icons.arrow_back_ios,color: AppColors.fontSubHeading,),
        actions: [
          Padding( padding: EdgeInsets.only(right: AppDimensions.defaultSpacing),
          child: Icon(Icons.settings,color: AppColors.fontSubHeading,),)
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(AppDimensions.defaultSpacing),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.all(Radius.circular(AppDimensions.radius)),
                    child: Image.asset(
                  AppAssets.user,
                      width: 120,
                    )
                  ),
                  LabelText(text: "Jacond Timbeline",fontSize:AppDimensions.fontSizeHeading ,),
                  LabelText(text: "jacondtimbeline@gmail.com",color: AppColors.fontSubHeading,),
                  Chip(label: Text("edit profile"),
                  backgroundColor: Colors.blue,
                    labelStyle: TextStyle(color: AppColors.background),
                  ),
                ],
              ),
            ),
            LabelText(text: "General",fontWeight: FontWeight.w700,fontSize: AppDimensions.fontSizeHeading,),
            AppDimensions.space2,
            ProfileAccountInfoTile(
                title: "Bank Location",
                subtitle: "7834 boulverd location 3323",
                leadingIcon: Icons.location_off,
                trailingIcon: Icons.arrow_forward_ios),
            ProfileAccountInfoTile(
                title: "My Wallet",
                subtitle: "Manage Your Wallet",
                leadingIcon: Icons.wallet,
                trailingIcon: Icons.arrow_forward_ios),
            AppDimensions.space2,
            LabelText(text: "Account",fontWeight: FontWeight.w700,fontSize: AppDimensions.fontSizeHeading,),
            GeneralAccountInfoTile(
                title: "My Account",
                leadingIcon: Icons.account_box,
                trailingIcon: Icons.arrow_forward_ios
            ),
            GeneralAccountInfoTile(
                title: "Notifcation",
                leadingIcon: Icons.notification_add_outlined,
                trailingIcon: Icons.arrow_forward_ios
            ),
            GeneralAccountInfoTile(
                title: "Privacy",
                leadingIcon: Icons.privacy_tip_outlined,
                trailingIcon: Icons.arrow_forward_ios
            ),
            GeneralAccountInfoTile(
                title: "About",
                leadingIcon: Icons.account_balance_outlined,
                trailingIcon: Icons.arrow_forward_ios
            ),
          ],
        ),
      )
    );
  }
}

