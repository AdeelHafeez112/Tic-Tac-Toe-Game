import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/screens/game_screen.dart';
import 'package:tic_tac_toe/provider/game_provider.dart';
import 'package:tic_tac_toe/screens/resume_screen.dart';
import 'package:tic_tac_toe/screens/select_mode_screen.dart';
import 'package:tic_tac_toe/widgets/play_widgets.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
              SizedBox(height: screenHeight * 0.12,),
              Container(
                height: screenHeight * 0.43,
                width: screenWidth * 0.6,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/main_logo.png"), // your image path
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.06,),
              GestureDetector(
                onTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (context) => SelectModeScreen()));
                },
                  child: PlayWidgets(text: 'Single Player', lightColor: gameProvider.singlePlayerLightColor, darkColor: gameProvider.singlePlayerDarkColor)),
              SizedBox(height: screenHeight * 0.04,),
              GestureDetector(
                onTap: (){
                  gameProvider.resetScores();
                  gameProvider.resetGame();
                  Navigator.push(context, MaterialPageRoute(builder: (context) => GameScreen()),);
                },
                  child: PlayWidgets(text: 'Multiplayer', lightColor: gameProvider.multiPlayerLightColor, darkColor: gameProvider.multiPlayerDarkColor)
              )
            ],
          )
        ),
      ),
    );
  }
}
