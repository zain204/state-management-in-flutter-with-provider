import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state/statemanagement/counterprovider.dart';

class Statemanage extends StatelessWidget {
  const Statemanage({super.key});



  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text("provider"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(Provider.of<Counterprovider>(context,listen: true).getcount().toString(),style: TextStyle(fontSize: 40),),
            ElevatedButton(onPressed: (){
              Provider.of<Counterprovider>(context,listen: false).increment();
            }, child: Text("add number"))
          ],
        ),
      ),
    );
  }
}