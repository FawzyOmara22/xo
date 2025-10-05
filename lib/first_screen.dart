import 'package:flutter/material.dart';
import 'package:xogame/player_card.dart';

class FirstScreen extends StatelessWidget {
  static const String routeName = 'first screen';
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/background.png'),
            fit: BoxFit.fill
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text('Pick who goes first?',style: TextStyle(
                fontSize:24,
                color:Colors.white,
                fontWeight: FontWeight.w500
              ),),
              SizedBox(height:17 ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  PlayerCard(imageName: 'x',),
                  PlayerCard(imageName: 'o',),
                  
                ],
              ),
              SizedBox(height: 26,)
            ],
          ),
        ),
      ),
    );
  }
}