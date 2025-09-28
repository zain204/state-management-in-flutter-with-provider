import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state/statemanagement/listmapprovider.dart';

class Updatedscreen extends StatelessWidget {
  final int index;
  const Updatedscreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    TextEditingController newnamecontroller = TextEditingController();
    TextEditingController newcontactcontroller = TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text("update data"),

      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height:50,width: 300,
            child:  TextField(
              controller: newnamecontroller,
              decoration: InputDecoration(
                hintText: "updated name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18)
                )),)),
                SizedBox(height: 10,),
            SizedBox(height:50,width: 300,
            child:  TextField(
              controller: newcontactcontroller,
              decoration: InputDecoration(
                     hintText: "updated contact",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18)
                )),)),
                SizedBox(height: 10,),
                ElevatedButton(onPressed: (){
                  Provider.of<Listmapprovider>(context,listen: false).updatedata({
                    'title':newnamecontroller.text,
                    'contact':newcontactcontroller.text
                  }, index);
                  newnamecontroller.clear();
                  newcontactcontroller.clear();
                  Navigator.pop(context);
                }, child: Text("update contact"))
          ],
        ),
      ),
    );
  }
}