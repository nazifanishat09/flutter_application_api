import 'package:flutter/material.dart';
import 'package:flutter_application_api/src/pages/news_Screen.dart';
import 'package:get/get.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(home:NewsScreen(),);
  }
}
