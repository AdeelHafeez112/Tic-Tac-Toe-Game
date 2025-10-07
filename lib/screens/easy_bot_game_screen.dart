import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tic_tac_toe/provider/game_provider.dart';
import 'package:tic_tac_toe/screens/home_screen.dart';
import 'package:tic_tac_toe/widgets/player_logo_widget.dart';


class EasyBotGameScreen extends StatefulWidget {
  const EasyBotGameScreen({super.key});

  @override
  State<EasyBotGameScreen> createState() => _EasyBotGameScreenState();
}

class _EasyBotGameScreenState extends State<EasyBotGameScreen> {
  @override
  Widget build(BuildContext context) {
    final gameProvider = Provider.of<GameProvider>(context, listen: false);

    var size = MediaQuery.of(context).size;
    double screenWidth = size.width; // device screen width
    double screenHeight = size.height; // device screen

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter, // start light at top
          end: Alignment.bottomCenter, // go dark at bottom
          colors: [gameProvider.lightColor, gameProvider.darkColor],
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
              SizedBox(height: screenHeight * 0.08),
              Padding(
                padding: EdgeInsets.only(
                  left: screenWidth * 0.025,
                  right: screenWidth * 0.07,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios_new,
                        color: Colors.white,
                      ), // Custom icon
                      onPressed: () {
                        Navigator.pop(context); // Custom back action
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.032),
              Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [ Consumer<GameProvider>(
                    builder: (context, provider, _) => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        PlayerLogoWidget(
                          playerLogoText: "assets/player_1.png",
                          signLogoText: "assets/X_Symbol.png",
                          detailText: 'You',
                          isActive: gameProvider.currentPlayer == "Player 1",
                        ),
                        SizedBox(width: screenWidth * 0.06),
                        Consumer(
                          builder: (context, provider, _) => Text("${gameProvider.playerOneScore} - ${gameProvider.playerTwoScore}",style:  TextStyle(
                            color: Colors.white,
                            fontSize: screenHeight * 0.028,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                offset: Offset(3, 3),
                                blurRadius: 5.0,
                                color: Colors.black54,
                              ),
                            ],
                          ),),
                        ),
                        SizedBox(width: screenWidth * 0.06),
                        PlayerLogoWidget(
                          playerLogoText: "assets/Easy_Bot.png",
                          signLogoText: "assets/O_Symbol.png",
                          detailText: 'Bot',
                          isActive: gameProvider.currentPlayer == "Player 2",
                        ),
                      ],
                    ),
                  ),]
              ),
              SizedBox(height: screenHeight * 0.07),
              Container(
                decoration: BoxDecoration(
                  color: gameProvider.gameBackgroundColor,
                  borderRadius: BorderRadius.circular(screenWidth * 0.03),
                  boxShadow: [
                    // Dark shadow (bottom-right)
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      offset: Offset(6, 6), // move shadow to right & down
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                width: screenWidth * 0.8,
                height: screenHeight * 0.37,
                padding: EdgeInsets.all(screenWidth * 0.025),
                child: Stack(
                  children: [
                    Consumer<GameProvider>(
                      builder: (context, provider, _) => GridView.count(
                        padding: EdgeInsets.zero,
                        crossAxisCount: 3,
                        crossAxisSpacing: screenWidth * 0.025,
                        mainAxisSpacing: screenWidth * 0.025,
                        shrinkWrap: true, // important
                        physics:
                        const NeverScrollableScrollPhysics(), //stop scrolling
                        children: List.generate(9, (index) {
                          return GestureDetector(
                            onTap: () {
                              gameProvider.handleTap(index);

                              // If it's bot's turn now, trigger bot move with a short delay
                              Future.delayed(const Duration(milliseconds: 800), () {
                                if (gameProvider.currentPlayer == "Player 2" && gameProvider.winner == "") {
                                  gameProvider.botMove();
                                }
                              });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: gameProvider.gameContainerColor,
                                borderRadius: BorderRadius.circular(
                                  screenWidth * 0.02,
                                ),
                              ),
                              child: Center(
                                child: gameProvider.board[index] == ""
                                    ? null
                                    : Image.asset(
                                  gameProvider.board[index] == "Player 1"
                                      ? "assets/X_Symbol.png"
                                      : "assets/O_Symbol.png",
                                  width: screenWidth * 0.4,
                                  height: screenHeight * 0.067,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    // Overlay when winner found
                    Consumer<GameProvider>(
                      builder: (context, provider, _) {
                        if (provider.winner == "") return SizedBox.shrink();
                        return Container(
                          decoration: BoxDecoration(
                            color: provider.gameBackgroundColor,
                            borderRadius: BorderRadius.circular(screenWidth * 0.02),
                          ),
                          child: Container(
                            width: double.infinity,
                            height: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  gameProvider.winner == 'Draw'
                                      ?"assets/Background.png"
                                      :"assets/win_background.png",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    height: screenHeight * 0.13,
                                    width: screenHeight * 0.2,
                                    decoration: BoxDecoration(
                                      image: DecorationImage(
                                        image: AssetImage(
                                          provider.winner == 'Draw'
                                              ? "assets/draw_image.png"
                                              : provider.winner == 'Player 1'
                                              ? "assets/player_1.png"
                                              : "assets/Easy_Bot.png",
                                        ),
                                        fit: BoxFit.contain,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: screenHeight * 0.015),
                                  Text(
                                    provider.winner == 'Draw'
                                        ? "Draw!"
                                        : provider.winner == 'Player 1'
                                        ? "You Win!"
                                        : "Bot Win!",
                                    style: TextStyle(
                                      fontSize: screenHeight * 0.026,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.035),
              GestureDetector(
                onTap: gameProvider.resetGame,
                child: Container(
                  height: screenHeight * 0.06,
                  width: screenWidth * 0.13,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter, // start light at top
                      end: Alignment.bottomCenter, // go dark at bottom
                      colors: [
                        gameProvider.multiPlayerDarkColor,
                        gameProvider.multiPlayerLightColor,
                      ],
                    ),
                    borderRadius: BorderRadius.circular(100),
                    boxShadow: [
                      // Dark shadow (bottom-right)
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        offset: Offset(6, 6), // move shadow to right & down
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(
                      Icons.rotate_left,
                      color: Colors.white,
                      size: screenHeight * 0.052,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
