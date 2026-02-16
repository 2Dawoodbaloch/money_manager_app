import 'package:flutter/material.dart';

class MainScreenHost extends StatelessWidget {
  const MainScreenHost({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Main Screen Host")),
      body: const Center(child: Text("Main Screen Host Content")),
    );
  }
}
