import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Task6 extends StatefulWidget {
  const Task6({super.key});

  @override
  State<Task6> createState() => _Task6State();
}

class _Task6State extends State<Task6> {
  Map<String,dynamic> bodyData={};
  Future<Typeid> getDetails() async{
    try{
      var apiResponse= await http.get(Uri.parse("https://official-joke-api.appspot.com/random_joke"));
      bodyData=jsonDecode(apiResponse.body);
      if(apiResponse.statusCode==200){
        return Typeid.fromJson(bodyData);
      }else{
        throw Exception("failed to get data");
      }
    }catch(e){
      throw Exception(e);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("API Task6"),
      ),
      body: FutureBuilder(
          future: getDetails(),
          builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }else if(snapshot.hasData){
          return Column(
            children: [
              Text("type:${bodyData["type"]}".toString()),
              Text("setup:${bodyData["setup"]}".toString()),
              Text("punchline:${bodyData["punchline"]}".toString()),
              Text("id:${bodyData["id"]}".toString()),
            ],
          );
        }else{
          return Text("data not found");
        }
      }),
    );
  }
}


class Typeid {
  String? type;
  String? setup;
  String? punchline;
  int? id;

  Typeid({this.type, this.setup, this.punchline, this.id});

  Typeid.fromJson(Map<String, dynamic> json) {
    type = json['type'];
    setup = json['setup'];
    punchline = json['punchline'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['type'] = this.type;
    data['setup'] = this.setup;
    data['punchline'] = this.punchline;
    data['id'] = this.id;
    return data;
  }
}