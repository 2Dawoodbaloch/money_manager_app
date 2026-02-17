import 'package:flutter/foundation.dart';

class MainScreenController  with ChangeNotifier{
  int _currentIndex = 0 ;

  int get currentIndex => _currentIndex;

  void setIndex(index){
    if (_currentIndex != index ){
      _currentIndex = index;
    }
    notifyListeners();
  }

}