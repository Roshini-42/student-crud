import 'package:api/ListApi/todo2.dart';
import 'package:api/ListApi/todo3.dart';

import 'package:api/ListApi/weather.dart';
import 'package:api/getmethod/task2.dart';
import 'package:api/getmethod/task3.dart';
import 'package:api/getmethod/task4.dart';
import 'package:api/getmethod/task5.dart';
import 'package:api/getmethod/task6.dart';
import 'package:api/new.dart';
import 'package:flutter/material.dart';

import 'ListApi/TodoList.dart';
import 'ListApi/evetask.dart';
import 'PostApi/Library.dart';
import 'PostApi/student.dart';
import 'ecommerce/home.dart';
import 'getmethod/task1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ), home: Student(),
       debugShowCheckedModeBanner: false,

    );
  }
}

