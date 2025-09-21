import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_project/core/resource/Appstyle.dart';
import 'package:news_project/core/resource/RoutesManager.dart';
import 'package:news_project/ui/home/screen/home_screen.dart';

import 'core/di/di.dart';

void main() {
  configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,// responsive fontsize
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          theme: AppStyle.lightTheme,
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          routes:
          {
            RoutesManager.home:(_)=>HomeScreen(),
          }
          ,
          initialRoute: RoutesManager.home,
        );
      },
    );
  }
}


