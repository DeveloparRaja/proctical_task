import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/post_controller.dart';
import 'view/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({Key? key}) : super(key: key) {
    Get.put(PostController());
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Posts Timer App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: HomeScreen(),
    );
  }
}
