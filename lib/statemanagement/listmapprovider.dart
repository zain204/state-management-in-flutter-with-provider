import 'package:flutter/material.dart';

class Listmapprovider extends ChangeNotifier {
  
  List<Map<String,dynamic>> mdata=[];

 void add(Map<String,dynamic> data){
      mdata.add(data);
      notifyListeners();
  }

  void updatedata(Map<String,dynamic> updatedData,int index){
    mdata[index] = updatedData;
    notifyListeners();
  }

  void delete(int index){
    mdata.removeAt(index);
    notifyListeners();
  }

  List<Map<String,dynamic>>  getdata()=> mdata ;
}