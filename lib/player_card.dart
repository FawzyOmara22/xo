import 'package:flutter/material.dart';

class PlayerCard extends StatelessWidget {
  String imageName;
  PlayerCard({required this.imageName});

  @override
  Widget build(BuildContext context) {
    return InkWell(
                    onTap: (){
                      Navigator.of(context).pushNamed('second screen');
                    },
                    child: Container(
                      padding: EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        color: Colors.white,
                      ),
                      child: Image.asset('assets/images/$imageName.png'),
                    ),
                  );
  }
}