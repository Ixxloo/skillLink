import 'package:flutter/material.dart';
import 'package:flutterproject/data/tasks_data.dart';

class task_card extends StatelessWidget {
  const task_card({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: ListView(children: [
      for(int i=0; i<initialTasks.length; i++)
        SizedBox(width: 700,
          child: Card(margin: EdgeInsets.all(20), elevation: 3, child: Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text(initialTasks[i].title, style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
                Text(initialTasks[i].budget.toString()+initialTasks[i].currency, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),)
              ],),
              SizedBox(height: 20,),
              Row(children: [
                Text("Category: "),
                Text(initialTasks[i].category ,style: TextStyle(fontWeight: FontWeight.bold),)
              ],),
              SizedBox(height: 10,),
              Row(children: [
                Text("Deadline: "),
                Text(initialTasks[i].deadline.toString() ,style: TextStyle(fontWeight: FontWeight.bold),),
              ],),
              SizedBox(height: 10,),
              Row(children: [
                Text("Requester: "),
                Text(initialTasks[i].requester.name ,style: TextStyle(fontWeight: FontWeight.bold),),
              ],),
              SizedBox(height: 10,),
              Text(initialTasks[i].description ,style: TextStyle(fontWeight: FontWeight.bold),)
            ],),
          ),),
        ),
    ],),);
  }
}
