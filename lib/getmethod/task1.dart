import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Task1 extends StatefulWidget {
  const Task1({super.key});

  @override
  State<Task1> createState() => _Task1State();
}

class _Task1State extends State<Task1> {
  Map<String,dynamic> bodyData={};
  Future<Classfile> getDetails() async{
    try {
      var apiResponse = await http.get(
          Uri.parse("https://api.agify.io/?name=meelad"));
      bodyData=jsonDecode(apiResponse.body);
      if (apiResponse.statusCode == 200) {
        return Classfile.fromJson(bodyData);
      }
      else {
         throw Exception("Failed to get data");
      }
    }
    catch(error){
      throw Exception(error);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("GetApi Example"),
      ),
      body:FutureBuilder(future: getDetails(), builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }
        else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }
        else if(snapshot.hasData){
          return Column(
            children: [
              Text("Count:${bodyData["count"]}".toString()),
              Text("Name:${bodyData["name"]}"),
              Text("Age:${bodyData["age"]}".toString()),
            ],
          );
        }
        else{
          return Text("No Data found");
        }
      }) ,
    );
  }
}



class Classfile {
  int? count;
  String? name;
  int? age;

  Classfile({this.count, this.name, this.age});

  Classfile.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    name = json['name'];
    age = json['age'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['name'] = this.name;
    data['age'] = this.age;
    return data;
  }
}

