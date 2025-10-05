import 'package:flutter/material.dart';
import 'package:xogame/first_screen.dart';
import 'package:xogame/scand_screen.dart';

void main(){
  runApp(xoGame());
}
class xoGame extends StatelessWidget {
 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        FirstScreen.routeName:(_)=>FirstScreen(),
        ScandScreen.routeName:(_)=>ScandScreen(),
      },
      initialRoute:FirstScreen.routeName ,
    );
  }
}