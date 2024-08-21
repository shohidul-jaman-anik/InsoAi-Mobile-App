
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingCubit extends Cubit<int> {
  SettingCubit(): super(Colors.blue.value);
  
  updateColor(Color color)async{
    SharedPreferences preferences = await SharedPreferences.getInstance();
    
    await preferences.setInt("selectedColor", color.value);
    emit(color.value);
  }

 Future<Color> getColor()async{
    SharedPreferences prefs = await SharedPreferences.getInstance();
    emit(prefs.getInt('selectedColor')??Colors.black.value);

   return Color(state);
  }
}