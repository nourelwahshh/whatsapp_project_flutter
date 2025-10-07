 
  import 'package:flutter/material.dart';

AppBar HomeAppBar(){
    return AppBar(
        backgroundColor: Colors.green,
        title: Text("WhatsApp",style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),),
        actions: [
          Icon(Icons.camera_alt_outlined,color: Colors.white),
          SizedBox(width: 12,),
          Icon(Icons.search,color: Colors.white,),
          SizedBox(width: 12,),
          Icon(Icons.more_vert,color: Colors.white,),
        ],
      );
  }
