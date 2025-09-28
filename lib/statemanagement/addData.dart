import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state/statemanagement/listmapprovider.dart';

class Adddata extends StatelessWidget {
  const Adddata({super.key});
   
  @override
  Widget build(BuildContext context) {
    TextEditingController namecontroller= TextEditingController();
    TextEditingController contactcontroller= TextEditingController();
    return Scaffold(
      appBar: AppBar(
        title: Text("Add new contact"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height:50,width:300,
            child: TextField(
              controller: namecontroller,
              decoration: InputDecoration(
                hintText: "add name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18)
                )
              ),
            )),
            SizedBox(height: 10,),
            SizedBox(height:50,width:300,
            child: TextField(
              controller: contactcontroller,
              decoration: InputDecoration(
                hintText: "add contact",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18)
                )
              ),
            )),
            SizedBox(height: 10,),
            ElevatedButton(onPressed: (){
              Provider.of<Listmapprovider>(context,listen: false).add({
                   'title':namecontroller.text,
                   'contact':contactcontroller.text
              });
              namecontroller.clear();
              contactcontroller.clear();
              Navigator.pop(context);
            }, child: Text("add to contacts"))
           
          ],
        ),
      ),
    );
  }
}