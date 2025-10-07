import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/game_provider.dart';

class PlayWidgets extends StatefulWidget {
  String text;
  Color lightColor;
  Color darkColor;
  PlayWidgets({super.key,required this.text,required this.lightColor,required this.darkColor});

  @override
  State<PlayWidgets> createState() => _PlayWidgetsState();
}

class _PlayWidgetsState extends State<PlayWidgets> {
  @override
  Widget build(BuildContext context) {

    final gameProvider = Provider.of<GameProvider>(context);

    var size = MediaQuery.of(context).size;
    double screenWidth = size.width;   // device screen width
    double screenHeight = size.height; // device screen height

    return Container(
      height: screenHeight * 0.074,
      width: screenWidth * 0.65,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,   // start light at top
          end: Alignment.topRight,  // go dark at bottom
          colors: [
            widget.lightColor,
            widget.darkColor,
          ],
        ),
        borderRadius: BorderRadius.circular(screenHeight * 0.04),
        boxShadow: [
          // Dark shadow (bottom-right)
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            offset: Offset(6, 6),  // move shadow to right & down
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Center(
        child: Text(
          widget.text,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: screenHeight * 0.026
          ),
        ),
      ),
    );
  }
}
