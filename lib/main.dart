import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mid_flutter_exam/bindings/StudentBinding.dart';
import 'package:mid_flutter_exam/views/HomeView.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/HomeScreen',
      getPages: [
        GetPage(
          name: '/HomeScreen',
          page: () => HomeView(),
          binding: StudentBinding(),
        ),
        //
      ],
    );
  }
}
