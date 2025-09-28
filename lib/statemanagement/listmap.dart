import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:state/statemanagement/addData.dart';
import 'package:state/statemanagement/listmapprovider.dart';
import 'package:state/statemanagement/updatedscreen.dart';

class Listmap extends StatelessWidget {
  const Listmap({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("provider"),
      ),
      body: Consumer<Listmapprovider>(
        builder: (ctx,Provider,__){
          var alldata = Provider.getdata();
        return Provider.getdata().isNotEmpty ? ListView.builder(
          itemCount: alldata.length,
          itemBuilder: (c,index){
             return ListTile(
              leading: Text('${index}'),
              title: Text('${alldata[index]['title']}'),
              subtitle: Text('${alldata[index]['contact']}'),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(onPressed: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Updatedscreen(index: index)));
                  }, icon: Icon(Icons.update)),
                  IconButton(onPressed: (){
                    context.read<Listmapprovider>().delete(index);
                  }, icon: Icon(Icons.delete,color: Colors.red,))
                ],
              ),
             );
          }): Center(child: Text("no contacts"));
      }),
      floatingActionButton: FloatingActionButton(onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Adddata()));
        
      },
      child: Icon(Icons.add),),
    );
  }
}