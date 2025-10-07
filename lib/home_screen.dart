import 'package:flutter/material.dart';
import 'package:whatsapp_project_flutter/const.dart';
import 'package:whatsapp_project_flutter/widgets/home_appbar.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            customchat(icon:Icons.lock, text: "Locked Chats"),
            customchat(icon:Icons.archive, text: "Archived Chats",count: 5),
        
        ListView.builder(
          physics: NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          itemCount: images.length,
          itemBuilder:(context,index)=>   my_chat(image:images[index],
          message:msgs[index], 
          name:names[index], 
          time:times[index]),)
        
        
        ],),
      ),
    );
  }

  Padding my_chat({
    required String image,
    required String name,
    required String message,
    required String time,
  }) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        CircleAvatar(radius: 25,backgroundImage: NetworkImage(image),),
        SizedBox(width: 15,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
          Text(name,style: TextStyle(fontSize: 18,color: Colors.black,
           fontWeight: FontWeight.bold),),
           Text(message,style: TextStyle(fontSize: 15,color: Colors.grey,))
        ],),
        Spacer(),
        Text(time,style: TextStyle(fontSize: 15,color: Colors.grey,))
      ],),
    );
  }
Widget customchat({
  required IconData icon,
  required String text,
  int? count,
}){
  return Padding(
    padding: const EdgeInsets.only(top: 20,left: 20),
    child: Row(children: [
      Icon(icon,color: Colors.green,),
      SizedBox(width: 12,),
      Text(text,style: TextStyle(fontWeight: FontWeight.bold,
      color: Colors.black,
      fontSize: 18),),
      SizedBox(width: 205,),
      if(count!=null)
      Text(count.toString(),style: TextStyle(color: Colors.green),),
    ],),);
}



List names=["Nour Elwahsh", "Donia Haitham", "Ahmed Mohamed","Farida Mazen ","Laila Yehia","Yasser Walid","Adam Omar","Fares Ahmed","Dalia Zein","sama nada"];
List images=[avatar1,avatar2,avatar3,avatar4,avatar5,avatar6,avatar7,avatar8,avatar9,avatar4];
List msgs=["good morning", "congratulations","thank you!","hello nour<3"," شكرا","no problem","yes"," session time 9:00 Am ","no",'ok'];
List times=["12:00 Am","5:00 Pm","3:30 Pm","10:22 Pm","6:45 Pm","1:00 Am","6:00 Pm","8:00 Pm","9:10 Am","4:54 Am"];
 }