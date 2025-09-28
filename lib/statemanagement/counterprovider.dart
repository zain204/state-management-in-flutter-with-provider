import 'package:flutter/material.dart';

class Counterprovider extends ChangeNotifier{
   int counter = 0;

   int getcount()=>counter;

   increment(){
    counter++;
    notifyListeners();
   } 

   decrement(){
    if (counter>0) {
      counter--;
      notifyListeners();
    }
   }

}