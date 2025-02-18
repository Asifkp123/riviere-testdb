import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import '../../../../../Constants/myColors.dart';

class AnimationText extends StatefulWidget {
  const AnimationText({super.key});

  @override
  State<AnimationText> createState() => _AnimationTextState();
}

class _AnimationTextState extends State<AnimationText> with TickerProviderStateMixin {
  final String text = "അതിരുകളില്ലാത്ത ആഗ്രഹങ്ങൾക്ക് ചിറകുകൾ നൽകാo";

  late List<AnimationController> controllers;
  late List<Animation<double>> fadeAnimations;
  late List<Animation<Offset>> moveAnimations;
  late List<String> characters;

  @override
  void initState() {
    super.initState();
    characters = splitMalayalamText(text);
    _setupAnimations();
  }

  List<String> splitMalayalamText(String text) {
    List<String> result = [];
    int i = 0;

    while (i < text.length) {
      if (text[i] == ' ') {
        result.add(' ');
        i++;
        continue;
      }

      int charLength = 1;

      if (i + 1 < text.length) {
        int nextChar = text.codeUnitAt(i + 1);

        if (nextChar == 0x0D4D) {
          charLength = 2;

          if (i + 2 < text.length) {
            int thirdChar = text.codeUnitAt(i + 2);
            if (thirdChar >= 0x0D15 && thirdChar <= 0x0D3A) {
              charLength = 3;
              int pos = i + 3;
              while (pos < text.length &&
                  ((text.codeUnitAt(pos) >= 0x0D3E && text.codeUnitAt(pos) <= 0x0D4E) ||
                      text.codeUnitAt(pos) == 0x0D4D)) {
                charLength++;
                pos++;
              }
            }
          }
        } else if ((nextChar >= 0x0D3E && nextChar <= 0x0D4E) || nextChar == 0x0D4D) {
          charLength = 2;
          int pos = i + 2;
          while (pos < text.length &&
              ((text.codeUnitAt(pos) >= 0x0D3E && text.codeUnitAt(pos) <= 0x0D4E) ||
                  text.codeUnitAt(pos) == 0x0D4D)) {
            charLength++;
            pos++;
          }
        }
      }

      result.add(text.substring(i, i + charLength));
      i += charLength;
    }
    return result;
  }

  void _setupAnimations() {
    controllers = List.generate(
      characters.length,
          (index) => AnimationController(
        duration: const Duration(milliseconds: 1200),
        vsync: this,
      ),
    );

    fadeAnimations = controllers.map((controller) {
      return CurvedAnimation(parent: controller, curve: Curves.easeInOut);
    }).toList();

    moveAnimations = List.generate(
      characters.length,
          (index) => Tween<Offset>(
            begin: Offset(0, 0.5 + 0.2 * sin(index * pi / 8)),
        end: Offset(0, 0),
      ).animate(
        CurvedAnimation(
          parent: controllers[index],
          curve: Curves.fastOutSlowIn,
        ),
      ),
    );

    for (int i = 0; i < controllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 150), () {
        if (mounted) {
          controllers[i].forward();
        }
      });
    }
  }


  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 0,
              runSpacing: 0,
              children: List.generate(
                characters.length,
                    (index) => SlideTransition(
                  position: moveAnimations[index],
                  child: FadeTransition(
                    opacity: fadeAnimations[index],
                    child: Text(
                      characters[index],
                      style: GoogleFonts.anekMalayalam(
                        color: blue3F9D,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        height: 1.5,
                        letterSpacing: 0,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
