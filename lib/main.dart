import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state/statemanagement/counterprovider.dart';
import 'package:state/statemanagement/listmap.dart';
import 'package:state/statemanagement/listmapprovider.dart';
import 'package:state/statemanagement/statemanage.dart';

void main() {
  runApp( MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context)=>Listmapprovider()),
          ChangeNotifierProvider(create: (context)=>Counterprovider())
      ],
      child: MyApp(),
      
      ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Listmap()
    );
  }
}