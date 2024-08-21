
import 'package:flutter/material.dart';

class Functions{

  Color getColor(Set<MaterialState> states,BuildContext context) {
    const Set<MaterialState> interactiveStates = <MaterialState>{
      MaterialState.selected,
      MaterialState.focused,
      MaterialState.pressed,
    };
    if (states.any(interactiveStates.contains)) {
      return Theme.of(context).primaryColor;
    }
    return Theme.of(context).brightness==Brightness.dark?Colors.black26 : Colors.white;
  }
}