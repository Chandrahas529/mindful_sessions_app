import 'package:flutter/cupertino.dart';
import 'package:mindful_sessions/models/ambience_model.dart';

class AmbienceProvider extends ChangeNotifier{
  Ambience? _ambience;

  Ambience? getAmbience(){
    return _ambience;
  }

  void setAmbience(Ambience audio){
    _ambience = audio;
    notifyListeners();
  }

  void removeAmbience(){
    _ambience = null;
  }

}