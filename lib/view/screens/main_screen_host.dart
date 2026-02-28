import 'package:flutter/material.dart';
import 'package:money_manager_app/controller/main_screen_controller.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/view/screens/home_profile_tab.dart';
import 'package:money_manager_app/view/screens/home_screen_tab.dart';
import 'package:provider/provider.dart';

class MainScreenHost extends StatefulWidget {
  const MainScreenHost({super.key});

  @override
  State<MainScreenHost> createState() => _MainScreenHostState();
}

class _MainScreenHostState extends State<MainScreenHost> {
  var currentIndex = 0;

  Widget buildTabContent(int index){
     switch(index) {
      case 0 : return  HomeScreenTab();
      case 1 : return  Container();
       case 2 : return Container();
       case 3 : return HomeProfileTab();
       default: return HomeProfileTab();

    }
  }


  @override
  Widget build(BuildContext context) {
    return Consumer<MainScreenController>(builder: (context,value, child){
      return Scaffold(
        // floatingActionButtonLocation:
        // FloatingActionButtonLocation.centerDocked,
        // floatingActionButton:
        // FloatingActionButton(onPressed: (){},
        //   shape : const CircleBorder(),
        //   child: Icon(
        //     Icons.add,
        //     color: AppColors.fontDarker,
        //   ),
        // ),
        body: buildTabContent(value.currentIndex),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: value.currentIndex,
          onTap: (index){
           value.setIndex(index);
          },
          unselectedItemColor: AppColors.fontLight,
          selectedItemColor: AppColors.secondaryDark,
          items: [
            BottomNavigationBarItem(
             icon: Image.asset("assets/icons/home-1.png"),
              label: "Home"
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/icons/chart-vertical.png"),
              label: "Stat",
            ),
            BottomNavigationBarItem(
              icon: Image.asset("assets/icons/wallet.png"),
              label: "Wallet",
            ),
            BottomNavigationBarItem(
                icon: Image.asset("assets/icons/user-1.png"),
                label: "User")
          ],
        ),
      );
    });
  }
}
