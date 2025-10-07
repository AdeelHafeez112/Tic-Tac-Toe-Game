import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/game_provider.dart';

class PlayerLogoWidget extends StatefulWidget {
  String playerLogoText;
  String signLogoText;
  String detailText;
  final bool isActive;

  PlayerLogoWidget({super.key,required this.playerLogoText,required this.signLogoText,required this.detailText,
  this.isActive=false});

  @override
  State<PlayerLogoWidget> createState() => _PlayerLogoWidgetState();
}

class _PlayerLogoWidgetState extends State<PlayerLogoWidget> {

  @override
  Widget build(BuildContext context) {

    final gameProvider = Provider.of<GameProvider>(context);

    var size = MediaQuery.of(context).size;
    double screenWidth = size.width;   // device screen width
    double screenHeight = size.height; // device screen height

    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent
      ),
      child: Column(
        children: [
          Container(
            height: screenHeight * 0.2,
            width: screenHeight * 0.12,
            decoration: BoxDecoration(
              color: gameProvider.playerLogoColor,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: widget.isActive ? gameProvider.playerOutlineColor :Colors.transparent,
                width: screenWidth * 0.015,
              ),
              boxShadow: [
                // Dark shadow (bottom-right)
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  offset: Offset(6, 6),  // move shadow to right & down
                  blurRadius: 6,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Column(
              children: [
                SizedBox(height: screenHeight * 0.015,),
                Container(
                  height: screenHeight * 0.071,
                  width: screenWidth * 0.155,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(widget.playerLogoText), // your image path
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: screenHeight * 0.012,),
                Text(widget.detailText,style: TextStyle(color: Colors.white),),
                SizedBox(height: screenHeight * 0.015,),
                Container(
                  height: screenHeight * 0.04,
                  width: screenWidth * 0.12,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(widget.signLogoText), // your image path
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: screenHeight * 0.01,),
          Text(widget.isActive ?"Your Turn":"",style: TextStyle(color: Colors.white70,fontWeight: FontWeight.bold),)
        ],
      ),
    );
  }
}
