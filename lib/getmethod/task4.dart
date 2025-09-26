import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Task4 extends StatefulWidget {
  const Task4({super.key});

  @override
  State<Task4> createState() => _Task4State();
}

class _Task4State extends State<Task4> {
  Map<String,dynamic> bodyData={};
  Future<Ipid> getDetails() async{
    try{
      var apiResponse= await http.get(Uri.parse("https://api.ipify.org/?format=json"));
      bodyData=jsonDecode(apiResponse.body);
      if(apiResponse.statusCode==200){
        return Ipid.fromJson(bodyData);
      }else{
          throw Exception("Failed to get data");
      }
    }catch(e){
      throw Exception(e);
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("API Task 4"),
      ),
      body: FutureBuilder(future: getDetails(), builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }else if(snapshot.hasData){
          return Column(
            children: [
              Text("ip:${bodyData["ip"]}".toString()),
            ],
          );
        }else{
          return Text("no data found");
        }
      }),
    );
  }
}



class Ipid {
  String? ip;

  Ipid({this.ip});

  Ipid.fromJson(Map<String, dynamic> json) {
    ip = json['ip'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ip'] = this.ip;
    return data;
  }
}
