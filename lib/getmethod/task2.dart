import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Task2 extends StatefulWidget {
  const Task2({super.key});

  @override
  State<Task2> createState() => _Task2State();
}

class _Task2State extends State<Task2> {
  Map<String,dynamic> bodyData={};
  Future<Probability> getDetails() async{
    try{
      var apiResponse= await http.get(Uri.parse("https://api.genderize.io/?name=luc"));
      bodyData=jsonDecode(apiResponse.body);
      if(apiResponse.statusCode==200){
        return Probability.fromJson(bodyData);
      }else{
        throw Exception("failed to get data");
      }
    }
    catch(e){
      throw Exception(e);
    }

  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
       title: Text("API Task 2"),
     ),
      body: FutureBuilder(future: getDetails(), builder:(BuildContext context,snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
        } else if (snapshot.hasError) {
          return Text("Error:${snapshot.error}");
        } else if (snapshot.hasData) {
          return Column(
            children: [
              Text("count:${bodyData["count"]}".toString()),
              Text("name:${bodyData["name"]}"),
              Text("gender:${bodyData["gender"]}".toString()),
              Text("probability:${bodyData["probability"]}".toString()),
            ],
          );
        }
        else{
          return Text("No data found");
        }
      }),
    );
  }
}

class Probability {
  int? count;
  String? name;
  String? gender;
  double? probability;

  Probability({this.count, this.name, this.gender, this.probability});

  Probability.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    name = json['name'];
    gender = json['gender'];
    probability = json['probability'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['name'] = this.name;
    data['gender'] = this.gender;
    data['probability'] = this.probability;
    return data;
  }
}