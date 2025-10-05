import 'package:flutter/material.dart';

typedef OnplayerClick = void Function(int);
class Cardplayer extends StatelessWidget {
   String symbolText;
   OnplayerClick onplayerClick;
   int index;
  Cardplayer({required this.symbolText,required this.index,required this.onplayerClick});
  @override
  Widget build(BuildContext context) {
    return Expanded(
             child: InkWell(
              onTap: (){
                onplayerClick(index);
              },

               child:symbolText.isEmpty?SizedBox( height: double.infinity,) :Image.asset('assets/images/$symbolText.png'),
                 ),
              
            );
            
  }
}