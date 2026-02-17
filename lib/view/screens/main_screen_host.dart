import 'package:flutter/material.dart';
import 'package:money_manager_app/helpers/constants/app_colors.dart';
import 'package:money_manager_app/view/screens/home_profile_tab.dart';
import 'package:money_manager_app/view/screens/home_screen_tab.dart';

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
    return Scaffold(
      appBar: AppBar(title: const Text("Main Screen Host")),
      body: buildTabContent(currentIndex),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index){
          currentIndex = index;
          setState(() {

          });
          print(currentIndex);
        },
        unselectedItemColor: AppColors.fontLight,
        selectedItemColor: AppColors.secondaryDark,
        items: const [
          BottomNavigationBarItem(
            icon: Image(image: AssetImage("assets/icons/home-1.png")),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Image(image: AssetImage("assets/icons/chart-vertical.png")),
            label: "Stat",
          ),
          BottomNavigationBarItem(
            icon: Image(image: AssetImage("assets/icons/wallet.png")),
            label: "Wallet",
          ),
          BottomNavigationBarItem(icon: Image(image: AssetImage("assets/icons/user-1.png")),label: "User")
        ],
      ),
    );
  }
}
