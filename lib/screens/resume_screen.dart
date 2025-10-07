import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/provider/game_provider.dart';
import 'package:tic_tac_toe/screens/game_screen.dart';
import 'package:tic_tac_toe/screens/home_screen.dart';

import '../widgets/play_widgets.dart';
import '../widgets/player_logo_widget.dart';


class ResumeScreen extends StatefulWidget {
  const ResumeScreen({super.key});

  @override
  State<ResumeScreen> createState() => _ResumeScreenState();
}

class _ResumeScreenState extends State<ResumeScreen> {
  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context);

    var size = MediaQuery.of(context).size;
    double screenWidth = size.width;   // device screen width
    double screenHeight = size.height; // device screen height


    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,   // start light at top
          end: Alignment.bottomCenter,  // go dark at bottom
          colors: [
            gameProvider.lightColor,
            gameProvider.darkColor,
          ],
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/Background.png"), // your image path
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: screenHeight * 0.18,),
                Column(
                  children:
                  [
                    Text("Multiplayer Mode",style: TextStyle(
                      color: Colors.white,
                      fontSize: screenHeight * 0.040,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          offset: Offset(3, 3),
                          blurRadius: 5.0,
                          color: Colors.black54,
                        ),
                      ],
                    ),),
                    Container(
                        height: screenHeight * 0.004,
                        width: screenWidth * 0.70,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black54,
                              blurRadius: 5,
                              offset: Offset(3, 3),
                            ),
                          ],
                        ),
                      ),

                  ]
                ),
                SizedBox(height: screenHeight * 0.07,),
                GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => GameScreen()),);
                    },
                    child: PlayWidgets(text: 'Resume', lightColor: gameProvider.multiPlayerLightColor, darkColor: gameProvider.multiPlayerDarkColor),
                ),
                SizedBox(height: screenHeight * 0.04,),
                GestureDetector(
                    onTap: (){
                      gameProvider.resetGame();
                      gameProvider.resetScores();
                      Navigator.push(context, MaterialPageRoute(builder: (context) => GameScreen()),);
                    },
                    child: PlayWidgets(text: 'New game', lightColor: gameProvider.singlePlayerLightColor, darkColor: gameProvider.singlePlayerDarkColor)
                ),
                SizedBox(height: screenHeight * 0.04,),
                GestureDetector(
                    onTap: (){
                      Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen()),);
                    },
                    child: PlayWidgets(text: 'Back', lightColor: gameProvider.gameBackgroundColor, darkColor: gameProvider.singlePlayerDarkColor)
                )
              ],
            )
        ),
      ),
    );
  }
}
