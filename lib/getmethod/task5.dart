import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Task5 extends StatefulWidget {
  const Task5({super.key});

  @override
  State<Task5> createState() => _Task5State();
}

class _Task5State extends State<Task5> {
  Map<String,dynamic> bodyData={};
  Future<Detail> getDetails() async{
   try{
     var apiResponse = await http.get(Uri.parse("https://ipinfo.io/161.185.160.93/geo"));
     bodyData=jsonDecode(apiResponse.body);
     if(apiResponse.statusCode==200){
       return Detail.fromJson(bodyData);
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
        title: Text("API Task5"),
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
              Text("city:${bodyData["city"]}".toString()),
              Text("region:${bodyData["region"]}".toString()),
              Text("country:${bodyData["country"]}".toString()),
              Text("loc:${bodyData["loc"]}".toString()),
              Text("org:${bodyData["org"]}".toString()),
              Text("postal:${bodyData["postal"]}".toString()),
              Text("timezone:${bodyData["timezone"]}".toString()),
              Text("readme:${bodyData["readme"]}".toString()),

            ],
          );
        }else{
          return Text("data not found");
        }
      }),
    );
  }
}


class Detail {
  String? ip;
  String? city;
  String? region;
  String? country;
  String? loc;
  String? org;
  String? postal;
  String? timezone;
  String? readme;

  Detail(
      {this.ip,
        this.city,
        this.region,
        this.country,
        this.loc,
        this.org,
        this.postal,
        this.timezone,
        this.readme});

  Detail.fromJson(Map<String, dynamic> json) {
    ip = json['ip'];
    city = json['city'];
    region = json['region'];
    country = json['country'];
    loc = json['loc'];
    org = json['org'];
    postal = json['postal'];
    timezone = json['timezone'];
    readme = json['readme'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ip'] = this.ip;
    data['city'] = this.city;
    data['region'] = this.region;
    data['country'] = this.country;
    data['loc'] = this.loc;
    data['org'] = this.org;
    data['postal'] = this.postal;
    data['timezone'] = this.timezone;
    data['readme'] = this.readme;
    return data;
  }
}