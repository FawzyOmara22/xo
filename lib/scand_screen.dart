import 'package:flutter/material.dart';
import 'package:xogame/cardplayer.dart';

class ScandScreen extends StatefulWidget {
 static const String routeName = 'second screen';

  @override
  State<ScandScreen> createState() => _ScandScreenState();
}

class _ScandScreenState extends State<ScandScreen> {
 List <String > bordState =['','','','','','','','',''];
 int player1Score =0;
 int player2Score =0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xff00D2FF),
              Color(0xff3A7BD5)
            ]
          )
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(44),
                    color: Colors.white,
                  ),
                  child: Text('X= $player1Score : O=$player2Score',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w600
                  ),),
                ),
                SizedBox(height: 32,),
                Text('Player 1’s Turn',style: TextStyle(
                  fontSize: 36,
                  color: Colors.white,
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: 24,),
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(44),
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Cardplayer(symbolText:bordState[0],index: 0,onplayerClick:onplayerClick ,),
                                Container(width: 2,color: Colors.black,),
                                Cardplayer(symbolText: bordState[1],index: 1,onplayerClick:onplayerClick ,),
                                Container(width: 2,color: Colors.black,),
                                Cardplayer(symbolText: bordState[2],index: 2,onplayerClick:onplayerClick ,),
                               
                              ],
                            ),
                          ),
                          Container(
                            height: 2,
                            color: Colors.black,
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Cardplayer(symbolText: bordState[3],index: 3,onplayerClick:onplayerClick ,),
                                Container(width: 2,color: Colors.black,),
                                Cardplayer(symbolText: bordState[4],index: 4,onplayerClick:onplayerClick ,),
                                Container(width: 2,color: Colors.black,),
                                Cardplayer(symbolText: bordState[5],index: 5,onplayerClick:onplayerClick ,),
                              ],
                            ),
                            
                          ),
                          // Container(height: 2,color: Colors.black,),
                          Expanded(
                            child: Row(
                              children: [
                                 Cardplayer(symbolText: bordState[6],index: 6,onplayerClick:onplayerClick ,),
                                 Container(width: 2,color: Colors.black,),
                                 Cardplayer(symbolText: bordState[7],index: 7,onplayerClick:onplayerClick ,),
                                 Container(width: 2,color: Colors.black,),
                                 Cardplayer(symbolText: bordState[8],index: 8,onplayerClick:onplayerClick ,),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        )),
    );
  }

  int counter = 0;

  void onplayerClick(int index) {

    if(bordState[index].isNotEmpty){
      return;
    }
    if(counter %2 ==0){
      bordState[index]='x';
    }else{
      bordState[index]='o';
    }
    counter++;
    if(playerWinn('x')){
      player1Score++;
     Future.delayed(Duration(seconds: 1),()=> resetBord());
    }else if(playerWinn('o')){
      player2Score++;
      Future.delayed(Duration(seconds: 1),resetBord);
    }
    else if(counter==9){
      Future.delayed(Duration(seconds: 1),resetBord);
    }
    setState(() {
      
    });
}
  bool playerWinn(String symbol){
    for(int i=0; i<3; i++){//colum
       if(bordState[i]==symbol &&
         bordState[i+3]==symbol &&
         bordState[i+6]==symbol
         ){
        return true;
       }
    };
    for(int i=0; i<9; i+=3){//row
       if(bordState[i]==symbol &&
         bordState[i+1]==symbol &&
         bordState[i+2]==symbol
         ){
        return true;
       }
       if(bordState[0]==symbol &&
         bordState[4]==symbol &&
         bordState[8]==symbol
         ){
        return true;
       }
       if(bordState[2]==symbol &&
         bordState[4]==symbol &&
         bordState[6]==symbol
         ){
        return true;
       }
       
    };
    return false;
  }
   
   void resetBord(){
    bordState =['','','','','','','','',''];
    counter=0;
    setState(() {
      
    });
   }
  

}