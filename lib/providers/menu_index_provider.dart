import 'package:flutter/cupertino.dart';

class MenuindexProvider extends ChangeNotifier{
  int _menuIndex = 0;

  void setIndex(int index){
    _menuIndex = index;
    notifyListeners();
  }

  int getIndex(){
    return _menuIndex;
  }
}