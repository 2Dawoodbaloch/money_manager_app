import 'package:flutter/material.dart';
import 'package:money_manager_app/controller/main_screen_controller.dart';
import 'package:money_manager_app/view/screens/main_screen_host.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => MainScreenController()),
    ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const MainScreenHost(),
      ) ,
    );

  }
}
