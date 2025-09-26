import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Task3 extends StatefulWidget {
  const Task3({super.key});

  @override
  State<Task3> createState() => _Task3State();
}

class _Task3State extends State<Task3> {
  Map<String ,dynamic> bodyData={};
  Future<Message> getDetails() async{
    try{
      var apiResponse=await http.get(Uri.parse("https://dog.ceo/api/breeds/image/random"));
      bodyData=jsonDecode(apiResponse.body);
      if(apiResponse.statusCode==200){
        return Message.fromJson(bodyData);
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
        title:Text("API Task3"),
      ),
      body: FutureBuilder(future: getDetails(), builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }else if(snapshot.hasData){
          return Column(
            children: [
              Text("message:${bodyData["message"]}".toString()),
              Text("status:${bodyData["status"]}".toString()),

            ],
          );
        }else{
          return Text("no data found");
        }
      }),

    );
  }
}
class Message {
  String? message;
  String? status;

  Message({this.message, this.status});

  Message.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

