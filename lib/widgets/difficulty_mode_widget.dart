import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/game_provider.dart';

class DifficultyModeWidget extends StatefulWidget {
  Color outlineColor;
  Color mainColor;
  String imagePath;
  String heading;
  DifficultyModeWidget({super.key,required this.heading,required this.imagePath,required this.mainColor,required this.outlineColor,});

  @override
  State<DifficultyModeWidget> createState() => _DifficultyModeWidgetState();
}

class _DifficultyModeWidgetState extends State<DifficultyModeWidget> {
  @override
  Widget build(BuildContext context) {

    final gameProvider = Provider.of<GameProvider>(context);

    var size = MediaQuery.of(context).size;
    double screenWidth = size.width;   // device screen width
    double screenHeight = size.height; // device screen height

    return Container(
      width: screenWidth * 0.8,
      padding: EdgeInsets.only(left: screenWidth * 0.13),
      child: Stack(
        clipBehavior: Clip.none, // 👈 allows the image to overflow
        children: [
          // 📦 Rectangle container
          Container(
            height: screenHeight * 0.075,
            width: double.infinity,
            decoration: BoxDecoration(
                color: widget.mainColor,
                borderRadius: BorderRadius.circular(screenHeight * 0.04), // rounded corner
                border: Border.all(
                    color: widget.outlineColor,
                    width: screenWidth * 0.008
                )
            ),
            alignment: Alignment.center,
            padding: EdgeInsets.only(left: screenWidth * 0.03),
            child: Text(
              widget.heading,
              style: TextStyle(fontSize: screenHeight * 0.026, fontWeight: FontWeight.bold,color: Colors.white),
            ),
          ),

          // 🟡 Circular image overlapping from left
          Positioned(
            left: -screenHeight * 0.060,
            top: -screenHeight * 0.018,
            bottom: -screenHeight * 0.018,
            child: CircleAvatar(
              radius: screenHeight * 0.055, // 👈 bigger than container height
              backgroundImage: AssetImage(widget.imagePath),
            ),
          ),
        ],
      ),
    );
  }
}
