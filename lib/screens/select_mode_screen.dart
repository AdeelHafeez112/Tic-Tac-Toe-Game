import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/provider/game_provider.dart';
import 'package:tic_tac_toe/screens/easy_bot_game_screen.dart';
import 'package:tic_tac_toe/screens/hard_mode_game_screen.dart';
import 'package:tic_tac_toe/screens/home_screen.dart';
import 'package:tic_tac_toe/screens/medium_bot_game_screen.dart';
import 'package:tic_tac_toe/widgets/difficulty_mode_widget.dart';

class SelectModeScreen extends StatefulWidget {
  const SelectModeScreen({super.key});

  @override
  State<SelectModeScreen> createState() => _SelectModeScreenState();
}

class _SelectModeScreenState extends State<SelectModeScreen> {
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
                SizedBox(height: screenHeight * 0.1),
                Padding(
                  padding: EdgeInsets.only(
                    left: screenWidth * 0.025,
                    right: screenWidth * 0.07,
                  ),
                  child: Row(
                    children: [
                      Column(
                         children: [
                           SizedBox(height: screenHeight * 0.01,),
                           IconButton(
                           icon: Icon(
                             Icons.arrow_back_ios_new,
                             color: Colors.white,
                           ), // Custom icon
                           onPressed: () {
                             Navigator.push(context, MaterialPageRoute(builder: (context) => HomeScreen())); // Custom back action
                           },
                         ),
                         ],
                      ),
                      SizedBox(width: screenWidth * 0.045,),
                      Column(
                          children:
                          [
                            Text("Select Difficulty",style: TextStyle(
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
                              width: screenWidth * 0.64,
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
                    ],
                  ),
                ),
                SizedBox(height: screenHeight *  0.09,),
                GestureDetector(
                  onTap: (){
                    gameProvider.resetGame();
                    gameProvider.resetScores();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => EasyBotGameScreen()));
                  },
                    child: DifficultyModeWidget(heading: "Easy Bot", imagePath: "assets/Easy_Bot.png", mainColor: gameProvider.easyModeColor, outlineColor: gameProvider.playerOutlineColor)
                ),
                SizedBox(height: screenHeight *  0.083,),
                GestureDetector(
                    onTap: (){
                      gameProvider.resetGame();
                      gameProvider.resetScores();
                      Navigator.push(context, MaterialPageRoute(builder: (context) => MediumBotGameScreen()));
                    },
                    child: DifficultyModeWidget(heading: "Medium Bot", imagePath: "assets/Medium_Bot.png", mainColor: gameProvider.mediumModeColor, outlineColor: gameProvider.multiPlayerDarkColor),
                ),

                SizedBox(height: screenHeight *  0.083,),
                GestureDetector(
                  onTap: (){
                    gameProvider.resetGame();
                    gameProvider.resetScores();
                    Navigator.push(context, MaterialPageRoute(builder: (context) => HardModeGameScreen()));
                  },
                  child: DifficultyModeWidget(heading: "Difficult Bot", imagePath: "assets/Hard_Bot.png", mainColor: gameProvider.hardModeColor, outlineColor: gameProvider.playerOutlineColor),
                ),

              ],
            )
        ),
      ),
    );
  }
}
