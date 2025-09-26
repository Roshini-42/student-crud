import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Student extends StatefulWidget {
  const Student({super.key});

  @override
  State<Student> createState() => _StudentState();
}

class _StudentState extends State<Student> {

  TextEditingController stuid=TextEditingController();
  TextEditingController name=TextEditingController();
  TextEditingController rollno=TextEditingController();
  TextEditingController year=TextEditingController();
  TextEditingController dept=TextEditingController();
  TextEditingController gender=TextEditingController();

  var response={};
  String message="";
  saveDetails() async{
    try{
      var Response= await http.post(Uri.parse("http://92.205.109.210:8051/api/create"),
          headers:{"Content-Type" : "application/json"},
          body:jsonEncode({
            "studentId" : stuid.text,
            "name":name.text,
            "rollno":rollno.text,
            "year":year.text,
            "department":dept.text,
            "gender":gender.text,
          })
      );

      if(Response.statusCode==201){
        setState(() {
          response=jsonDecode(Response.body);
          message=response["message"];
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
        stuid.clear();
        name.clear();
        rollno.clear();
        year.clear();
        dept.clear();
        gender.clear();
      }
      else{
        throw Exception("failed to get data");
      }

    }
    catch(e){
      throw Exception(e);
    }
  }


  Map<String, dynamic> bodyData ={};
  List data=[];
  Future<DetailClass> getDetails() async{
    try{
      var apiResponse = await http.get(Uri.parse("http://92.205.109.210:8051/api/getall"));
      bodyData=jsonDecode(apiResponse.body);
      data=bodyData["data"];

      if(apiResponse.statusCode==201){
        return DetailClass.fromJson(bodyData);
      }
      else {
        throw Exception("failed to get data");
      }
    }
    catch(e){
      throw Exception(e);
    }
  }

  Future<void> update(int id) async {
    try {
      var response = await http.post(
        Uri.parse("http://92.205.109.210:8051/api/update/$id"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "studentId": stuid.text,
          "name": name.text,
          "rollno": rollno.text,
          "year": year.text,
          "department": dept.text,
          "gender": gender.text,
        }),
      );

      var bodyData = jsonDecode(response.body);

      if (response.statusCode == 200) {
        setState(() {
          message = bodyData["message"];
         setState(() {
           f1 = getDetails();
         });
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(message)),
        );
      } else {
        throw Exception("Failed to update data");
      }
    } catch (e) {
      throw Exception(e);
    }
  }


  //Delete record
  deleteStudent(int id) async{
    try {

      var apiResponse = await http.post(
          Uri.parse("http://92.205.109.210:8051/api/delete/$id"));
      var bodyData=jsonDecode(apiResponse.body) ;
      if(apiResponse.statusCode==200)
        {
          setState(() {
             message=bodyData["message"];
          });
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
          print("successfully deleted");
          setState(() {
            f1=getDetails();
          });
        }
      else{
         throw Exception("Failed to delete data");
      }

    }
    catch(e){
      throw Exception(e);
    }
  }

  late  var f1=getDetails();
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Student Detail Record")),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: stuid,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.perm_identity),
                    hintText: "Enter student id",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                 
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: name,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                    hintText: "Enter student name",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: rollno,
                decoration: InputDecoration(
                    prefixIcon: Icon(Icons.format_list_numbered),
                    hintText: "Enter student rollno",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: year,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.calendar_today),
                    hintText: "Enter student year",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: dept,
                decoration: InputDecoration(
                   prefixIcon:Icon(Icons.school),
                    hintText: "Enter student dept",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    )
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: gender,
                decoration: InputDecoration(
                  prefixIcon:Icon(Icons.wc),
                    hintText: "Enter student gender",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    )
                ),
              ),
            ),


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(onPressed: (){
                saveDetails();
              },style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey,
                foregroundColor: Colors.black,
                elevation: 9,
              ), child: Text("Save",style: TextStyle(
                // color: Colors.black
              ),)),
            ),


            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("Student Previous Record",style: TextStyle(
                  fontSize: 25,color: Colors.indigo[300]),),
            ),


            FutureBuilder(future: f1, builder: (BuildContext context,snapshot){
              if(snapshot.connectionState==ConnectionState.waiting){
                return CircularProgressIndicator();
              }
              else if(snapshot.hasError){
                return Text("Error:${snapshot.error}");
              }
              else if(snapshot.hasData){
                return SizedBox(
                  height: 800,
                  width: double.infinity,
                  child: ListView.builder(
                      // physics: NeverScrollableScrollPhysics(),
                      itemCount: data.length,
                      itemBuilder: (BuildContext context,index){
                        return Column(
                          children: [
                            Card(
                              elevation:9,
                              color: Colors.grey,
                              child: ListTile(
                                title: Column(

                                  children: [
                                    Text("Id: ${data[index]["_id"]}".toString()),
                                    Text("StudentId: ${data[index]["studentId"]}".toString()),
                                    Text("Name: ${data[index]["name"]}".toString()),
                                    Text("RollNo: ${data[index]["rollno"]}".toString()),
                                    Text("Year: ${data[index]["year"]}".toString()),
                                    Text("Department: ${data[index]["department"]}".toString()),
                                    Text("Gender: ${data[index]["gender"]}".toString()),

                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: InkWell(
                                              onTap: (){

                                                stuid.text = data[index]["studentId"].toString();
                                                name.text = data[index]["name"];
                                                rollno.text = data[index]["rollno"];
                                                year.text = data[index]["year"];
                                                dept.text = data[index]["department"];
                                                gender.text = data[index]["gender"];

                                                showDialog(context: context, builder: (context){
                                                  return AlertDialog(

                                                      title: Column(
                                                        children: [
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(

                                                              controller: stuid,
                                                              decoration: InputDecoration(
                                                                  labelText: "Student Id",
                                                                  border: OutlineInputBorder(

                                                                    borderRadius: BorderRadius.circular(10),
                                                                  )
                                                              ),
                                                            ),
                                                          ),

                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: name,
                                                              decoration: InputDecoration(
                                                                  labelText:"Name",
                                                                  border: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(10),
                                                                  )
                                                              ),
                                                            ),
                                                          ),

                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: rollno,
                                                              decoration: InputDecoration(
                                                                  labelText:"Rollno",
                                                                  border: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(10),
                                                                  )
                                                              ),
                                                            ),
                                                          ),

                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: year,
                                                              decoration: InputDecoration(
                                                                  labelText:"Year",
                                                                  border: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(10),
                                                                  )
                                                              ),
                                                            ),
                                                          ),

                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: dept,
                                                              decoration: InputDecoration(
                                                                  labelText:"Department",
                                                                  border: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(10),
                                                                  )
                                                              ),
                                                            ),
                                                          ),

                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: TextFormField(
                                                              controller: gender,
                                                              decoration: InputDecoration(
                                                                  labelText:"Gender",
                                                                  border: OutlineInputBorder(
                                                                    borderRadius: BorderRadius.circular(10),
                                                                  )
                                                              ),
                                                            ),
                                                          ),
                                                          Padding(
                                                            padding: const EdgeInsets.all(8.0),
                                                            child: ElevatedButton(onPressed: (){
                                                              setState(() {
                                                                update(data[index]["studentId"]);
                                                              });
                                                              Navigator.pop(context);
                                                            },style: ElevatedButton.styleFrom(
                                                              backgroundColor: Colors.blueGrey,
                                                              foregroundColor: Colors.black,
                                                              elevation: 9,
                                                            ), child: Text("Update")),
                                                          ),


                                                        ],
                                                      )

                                                  );
                                                });
                                              },
                                              child: Icon(Icons.edit,color: Colors.blueGrey[900])),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: InkWell(
                                              onTap:(){

                                                showDialog(context: context,
                                                    builder:(context){
                                                      return AlertDialog(
                                                          title: Column(
                                                            children: [
                                                              Padding(
                                                                padding: const EdgeInsets.all(8.0),
                                                                child: Text("Are you sure ?"),
                                                              ),
                                                              Row(
                                                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                                                children: [
                                                                  ElevatedButton(onPressed: (){
                                                                    setState(() {

                                                                      deleteStudent(data[index]["studentId"]);
                                                                    });

                                                                    Navigator.pop(context);

                                                                  },style: ElevatedButton.styleFrom(
                                                                    backgroundColor: Colors.blueGrey,
                                                                    foregroundColor: Colors.black,
                                                                    elevation: 9,
                                                                  ), child: Text("yes")),
                                                                  ElevatedButton(onPressed: (){
                                                                    Navigator.pop(context);
                                                                  },style: ElevatedButton.styleFrom(
                                                                    backgroundColor: Colors.blueGrey,
                                                                    foregroundColor: Colors.black,
                                                                    elevation: 9,
                                                                  ), child: Text("no"))
                                                                ],
                                                              )
                                                            ],
                                                          )
                                                      );
                                                    });
                                              },
                                              child: Icon(Icons.delete,color: Colors.blueGrey[900],)),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        );

                      }),
                );
              }
              else{
                return Text("data not found");
              }
            })
          ],
        ),
      ),
    );
  }
}



class DetailClass {
  List<Data>? data;

  DetailClass({this.data});

  DetailClass.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? sId;
  int? studentId;
  String? name;
  String? rollno;
  String? year;
  String? department;
  String? gender;
  int? iV;

  Data(
      {this.sId,
        this.studentId,
        this.name,
        this.rollno,
        this.year,
        this.department,
        this.gender,
        this.iV});

  Data.fromJson(Map<String, dynamic> json) {
    sId = json['_id'];
    studentId = json['studentId'];
    name = json['name'];
    rollno = json['rollno'];
    year = json['year'];
    department = json['department'];
    gender = json['gender'];
    iV = json['__v'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['_id'] = this.sId;
    data['studentId'] = this.studentId;
    data['name'] = this.name;
    data['rollno'] = this.rollno;
    data['year'] = this.year;
    data['department'] = this.department;
    data['gender'] = this.gender;
    data['__v'] = this.iV;
    return data;
  }
}
