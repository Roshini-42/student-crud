import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Todo3 extends StatefulWidget {
  const Todo3({super.key});

  @override
  State<Todo3> createState() => _Todo3State();
}

class _Todo3State extends State<Todo3> {
  Map<String,dynamic> bodyData={};
  List results=[];
  Future<ResultClass> getDetails() async{
   try{
     var apiResponse=await http.get(Uri.parse("https://randomuser.me/api/"));
     bodyData=jsonDecode(apiResponse.body);
     results=bodyData["results"];
     print(bodyData);
     print(results.length);
     print(apiResponse.statusCode);
     if(apiResponse.statusCode==200){
       return ResultClass.fromJson(bodyData);
     }else{
       throw Exception("failed to get data");
     }
   }
   catch(e){
     throw Exception(e);
   }
  }
  late final f1=getDetails();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("todo3 list"),
        ),
      body: FutureBuilder(future: f1, builder: (BuildContext context,snapshot){
        if(snapshot.connectionState==ConnectionState.waiting){
          return CircularProgressIndicator();
        }else if(snapshot.hasError){
          return Text("Error:${snapshot.error}");
        }else if(snapshot.hasData){
          return ListView.builder(
              itemCount: results.length,
              itemBuilder:(BuildContext context,index){
                final res=results[index];
              return Column(
                children: [
                  Text(res["login"]["sha1"]),
                  // Text(res["id"]["value"].toString()),
                  // Text("gender:${res["gender"]}".toString()),
                  // Text("title:${res["name"]["title"]}".toString()),
                  // Text("first:${results[0]["name"]["first"]}".toString()),
                 //  Text("last:${results[index]["name"]["last"]}".toString()),
                 //  Text("number:${results[index]["location"]["street"]["number"]}".toString()),
                 //  Text("name:${results[index]["location"]["street"]["name"]}".toString()),
                 //  Text("city:${results[index]["city"]}".toString()),
                 //  Text("state:${results[index]["state"]}".toString()),
                 //  Text("country:${results[index]["country"]}".toString()),
                 //  Text("postcode:${results[index]["postcode"]}".toString()),
                 // // Text("latitude:${results[index]["coordinates"]["latitude"]}".toString()),
                 //  Text("longitude:${results[index]["coordinates"]["longitude"]}".toString()),
                 //  Text("offset:${results[index]["timezone"]["offset"]}".toString()),
                 //  Text("description:${results[index]["timezone"]["description"]}".toString()),
                 //  Text("email:${results[index]["email"]}".toString()),
                 //  Text("uuid:${results[index]["login"]["uuid"]}".toString()),
                 //  Text("password:${results[index]["login"]["password"]}".toString()),
                 //  Text("salt:${results[index]["login"]["salt"]}".toString()),
                 //  Text("md5:${results[index]["login"]["md5"]}".toString()),
                 //  Text("sha1:${results[index]["login"]["sha1"]}".toString()),
                 //  Text("sha256:${results[index]["login"]["sha256"]}".toString()),
                 //  Text("date:${results[index]["dob"]["date"]}".toString()),
                 //  Text("age:${results[index]["dob"]["age"]}".toString()),
                 //  Text("date:${results[index]["registered"]["date"]}".toString()),
                 //  Text("age:${results[index]["registered"]["age"]}".toString()),
                 //  Text("phone:${results[index]["phone"]}".toString()),
                 //  Text("cell:${results[index]["cell"]}".toString()),
                 //  Text("name:${results[index]["id"]["name"]}".toString()),
                 //  Text("value:${results[index]["id"]["value"]}".toString()),
                 //  Text("large:${results[index]["picture"]["large"]}".toString()),
                 //  Text("medium:${results[index]["picture"]["medium"]}".toString()),
                 //  Text("thumbnail:${results[index]["picture"]["thumbnail"]}".toString()),
                 //  Text("nat:${results[index]["nat"]}".toString()),
                 //  Text("seed:${bodyData["info"]["seed"]}".toString()),
                 //  Text("results:${bodyData["info"]["results"]}".toString()),
                 //  Text("page:${bodyData["info"]["page"]}".toString()),
                 //  Text("version:${bodyData["info"]["version"]}".toString()),
                ],
              )  ;
              } );
        }else{
          return Text("no data found");
        }
      }),
    );
  }
}


class ResultClass {
  List<Results>? results;
  Info? info;

  ResultClass({this.results, this.info});

  ResultClass.fromJson(Map<String, dynamic> json) {
    if (json['results'] != null) {
      results = <Results>[];
      json['results'].forEach((v) {
        results!.add(new Results.fromJson(v));
      });
    }
    info = json['info'] != null ? new Info.fromJson(json['info']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.results != null) {
      data['results'] = this.results!.map((v) => v.toJson()).toList();
    }
    if (this.info != null) {
      data['info'] = this.info!.toJson();
    }
    return data;
  }
}

class Results {
  String? gender;
  Name? name;
  Location? location;
  String? email;
  Login? login;
  Dob? dob;
  Dob? registered;
  String? phone;
  String? cell;
  Id? id;
  Picture? picture;
  String? nat;

  Results(
      {this.gender,
        this.name,
        this.location,
        this.email,
        this.login,
        this.dob,
        this.registered,
        this.phone,
        this.cell,
        this.id,
        this.picture,
        this.nat});

  Results.fromJson(Map<String, dynamic> json) {
    gender = json['gender'];
    name = json['name'] != null ? new Name.fromJson(json['name']) : null;
    location = json['location'] != null
        ? new Location.fromJson(json['location'])
        : null;
    email = json['email'];
    login = json['login'] != null ? new Login.fromJson(json['login']) : null;
    dob = json['dob'] != null ? new Dob.fromJson(json['dob']) : null;
    registered = json['registered'] != null
        ? new Dob.fromJson(json['registered'])
        : null;
    phone = json['phone'];
    cell = json['cell'];
    id = json['id'] != null ? new Id.fromJson(json['id']) : null;
    picture =
    json['picture'] != null ? new Picture.fromJson(json['picture']) : null;
    nat = json['nat'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gender'] = this.gender;
    if (this.name != null) {
      data['name'] = this.name!.toJson();
    }
    if (this.location != null) {
      data['location'] = this.location!.toJson();
    }
    data['email'] = this.email;
    if (this.login != null) {
      data['login'] = this.login!.toJson();
    }
    if (this.dob != null) {
      data['dob'] = this.dob!.toJson();
    }
    if (this.registered != null) {
      data['registered'] = this.registered!.toJson();
    }
    data['phone'] = this.phone;
    data['cell'] = this.cell;
    if (this.id != null) {
      data['id'] = this.id!.toJson();
    }
    if (this.picture != null) {
      data['picture'] = this.picture!.toJson();
    }
    data['nat'] = this.nat;
    return data;
  }
}

class Name {
  String? title;
  String? first;
  String? last;

  Name({this.title, this.first, this.last});

  Name.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    first = json['first'];
    last = json['last'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['first'] = this.first;
    data['last'] = this.last;
    return data;
  }
}

class Location {
  Street? street;
  String? city;
  String? state;
  String? country;
  String? postcode;
  Coordinates? coordinates;
  Timezone? timezone;

  Location(
      {this.street,
        this.city,
        this.state,
        this.country,
        this.postcode,
        this.coordinates,
        this.timezone});

  Location.fromJson(Map<String, dynamic> json) {
    street =
    json['street'] != null ? new Street.fromJson(json['street']) : null;
    city = json['city'];
    state = json['state'];
    country = json['country'];
    postcode = json['postcode'];
    coordinates = json['coordinates'] != null
        ? new Coordinates.fromJson(json['coordinates'])
        : null;
    timezone = json['timezone'] != null
        ? new Timezone.fromJson(json['timezone'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.street != null) {
      data['street'] = this.street!.toJson();
    }
    data['city'] = this.city;
    data['state'] = this.state;
    data['country'] = this.country;
    data['postcode'] = this.postcode;
    if (this.coordinates != null) {
      data['coordinates'] = this.coordinates!.toJson();
    }
    if (this.timezone != null) {
      data['timezone'] = this.timezone!.toJson();
    }
    return data;
  }
}

class Street {
  int? number;
  String? name;

  Street({this.number, this.name});

  Street.fromJson(Map<String, dynamic> json) {
    number = json['number'];
    name = json['name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['number'] = this.number;
    data['name'] = this.name;
    return data;
  }
}

class Coordinates {
  String? latitude;
  String? longitude;

  Coordinates({this.latitude, this.longitude});

  Coordinates.fromJson(Map<String, dynamic> json) {
    latitude = json['latitude'];
    longitude = json['longitude'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['latitude'] = this.latitude;
    data['longitude'] = this.longitude;
    return data;
  }
}

class Timezone {
  String? offset;
  String? description;

  Timezone({this.offset, this.description});

  Timezone.fromJson(Map<String, dynamic> json) {
    offset = json['offset'];
    description = json['description'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['offset'] = this.offset;
    data['description'] = this.description;
    return data;
  }
}

class Login {
  String? uuid;
  String? username;
  String? password;
  String? salt;
  String? md5;
  String? sha1;
  String? sha256;

  Login(
      {this.uuid,
        this.username,
        this.password,
        this.salt,
        this.md5,
        this.sha1,
        this.sha256});

  Login.fromJson(Map<String, dynamic> json) {
    uuid = json['uuid'];
    username = json['username'];
    password = json['password'];
    salt = json['salt'];
    md5 = json['md5'];
    sha1 = json['sha1'];
    sha256 = json['sha256'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uuid'] = this.uuid;
    data['username'] = this.username;
    data['password'] = this.password;
    data['salt'] = this.salt;
    data['md5'] = this.md5;
    data['sha1'] = this.sha1;
    data['sha256'] = this.sha256;
    return data;
  }
}

class Dob {
  String? date;
  int? age;

  Dob({this.date, this.age});

  Dob.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    age = json['age'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['age'] = this.age;
    return data;
  }
}

class Id {
  String? name;
  String? value;

  Id({this.name, this.value});

  Id.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['value'] = this.value;
    return data;
  }
}

class Picture {
  String? large;
  String? medium;
  String? thumbnail;

  Picture({this.large, this.medium, this.thumbnail});

  Picture.fromJson(Map<String, dynamic> json) {
    large = json['large'];
    medium = json['medium'];
    thumbnail = json['thumbnail'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['large'] = this.large;
    data['medium'] = this.medium;
    data['thumbnail'] = this.thumbnail;
    return data;
  }
}

class Info {
  String? seed;
  int? results;
  int? page;
  String? version;

  Info({this.seed, this.results, this.page, this.version});

  Info.fromJson(Map<String, dynamic> json) {
    seed = json['seed'];
    results = json['results'];
    page = json['page'];
    version = json['version'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['seed'] = this.seed;
    data['results'] = this.results;
    data['page'] = this.page;
    data['version'] = this.version;
    return data;
  }
}
