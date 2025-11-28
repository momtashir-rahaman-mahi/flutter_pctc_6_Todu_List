
import 'package:flutter/material.dart';
import 'package:pract_6/userinfo.dart';

import 'Home.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: MaterialApp(
        theme: ThemeData(
            primaryColor: Colors.red,
            appBarTheme: AppBarTheme(
              color: Colors.red,
            ),
            elevatedButtonTheme: ElevatedButtonThemeData(
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent
                )
            ),
            scaffoldBackgroundColor: Colors.white60),
        title: "4th flutter class",
       home: userinfo(),// / using for note pade
       /// home:  UserInfo(),
        ///home: Home(),   //// using for counting
      ),
    );

  }

}
