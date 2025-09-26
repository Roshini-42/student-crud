import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class Library extends StatefulWidget {
  const Library({super.key});

  @override
  State<Library> createState() => _LibraryState();
}

class _LibraryState extends State<Library> {
  TextEditingController id=TextEditingController();
  TextEditingController title=TextEditingController();
  TextEditingController author=TextEditingController();
  TextEditingController genre=TextEditingController();
  TextEditingController status=TextEditingController();
  var response={};
  String message="";
  saveDetails() async{
    try {
      var apiResponse = await http.post(
          Uri.parse("http://92.205.109.210:8051/library/create"),
          headers: {"Content-Type": "application/json"},
          body: jsonEncode({
            "title":title.text,
            "author": author.text,
            "genre": genre.text,
            "availabilityStatus":status.text
          }));
      if(apiResponse.statusCode==201){
         setState(() {
           response=jsonDecode(apiResponse.body);
           message=response["message"];
         });
         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
         id.clear();
         title.clear();
         author.clear();
         genre.clear();
         status.clear();
      }
      else{
        throw Exception("Failed to add book");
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
        title: Text("Post Example"),
      ),
      body: Column(
        children: [
          TextFormField(
            controller: id,
            decoration: InputDecoration(
              hintText: "Id"
            ),
          ),
          TextFormField(
            controller: title,
            decoration: InputDecoration(
                hintText: "booktitle"
            ),
          ),
          TextFormField(
            controller: author,
            decoration: InputDecoration(
                hintText: "author"
            ),
          ),
          TextFormField(
            controller: genre,
            decoration: InputDecoration(
                hintText: "genre"
            ),
          ),
          TextFormField(
            controller: status,
            decoration: InputDecoration(
                hintText: "status"
            ),
          ),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){
            saveDetails();
          }, child: Text("Save")),
        ],
      )
    );
  }
}
