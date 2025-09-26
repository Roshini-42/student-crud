import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

class Todo2 extends StatefulWidget {
  const Todo2({super.key});

  @override
  State<Todo2> createState() => _Todo2State();
}

class _Todo2State extends State<Todo2> {
  Map<String, dynamic> bodyData={};
  List country=[];
  Future<CountryClass> getDetails() async{
    try{
      var apiResponse= await http.get(Uri.parse("https://api.nationalize.io/?name=nathaniel"));
      bodyData=jsonDecode(apiResponse.body);
      country=bodyData["country"];
      if(apiResponse.statusCode==200){
        return CountryClass.fromJson(bodyData);
      }
      else{
        throw Exception("failed to get data");
      }
    }
    catch(e){
      throw Exception(e);
    }
  }
  late final f2=getDetails();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("todo  2"),
      ),
      body: FutureBuilder(future: f2, builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }else if(snapshot.hasData){
          return ListView.builder(
              itemCount: country.length,
              itemBuilder: (BuildContext context, index){
                return Column(
                  children: [
                    Text("count:${bodyData["count"]}".toString()),
                    Text("name:${bodyData["name"]}".toString()),
                    Text("country_id:${country[index]["country_id"]}".toString()),
                    Text("probability:${country[index]["probability"]}".toString()),
                  ],
                );
              });
        }
        else{
          return Text("data not found");
        }
      }),
    );
  }
}


class CountryClass {
  int? count;
  String? name;
  List<Country>? country;

  CountryClass({this.count, this.name, this.country});

  CountryClass.fromJson(Map<String, dynamic> json) {
    count = json['count'];
    name = json['name'];
    if (json['country'] != null) {
      country = <Country>[];
      json['country'].forEach((v) {
        country!.add(new Country.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['count'] = this.count;
    data['name'] = this.name;
    if (this.country != null) {
      data['country'] = this.country!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Country {
  String? countryId;
  double? probability;

  Country({this.countryId, this.probability});

  Country.fromJson(Map<String, dynamic> json) {
    countryId = json['country_id'];
    probability = json['probability'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['country_id'] = this.countryId;
    data['probability'] = this.probability;
    return data;
  }
}