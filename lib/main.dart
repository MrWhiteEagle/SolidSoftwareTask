import 'dart:math';
import 'package:flutter/material.dart';
import 'package:solidsoftware_task/colortextfield.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

Color bgcolor = Colors.white;
Color textColor = Colors.black;
bool triggered = false;

class _MainAppState extends State<MainApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: bgcolor,
        body: SizedBox.expand(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () => updateColor(null),
            child: triggered ? attachContent('Hello There!') : Container(),
          ),
        ),
      ),
    );
  }

  Widget attachContent(String text) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: TextStyle(
                fontSize: 24,
                color: textColor,
                fontFamily: 'Roboto',
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Tap anywhere to change colors\n Or Specify one below:',
              style: TextStyle(
                fontSize: 16,
                color: textColor,
                fontFamily: 'Roboto',
              ),
              textAlign: TextAlign.center,
            ),
            Column(
              spacing: 10,
              children: [
                ColorTextField(
                  textColor: textColor,
                  argbcolor: Colors.red,
                  label: 'Red',
                  editedCallback: (value) {
                    int nr = int.tryParse(value) ?? 0;
                    updateColor(nr, null, null);
                  },
                ),
                ColorTextField(
                  textColor: textColor,
                  argbcolor: Colors.green,
                  label: 'Green',
                  editedCallback: (value) {
                    int nr = int.tryParse(value) ?? 0;
                    updateColor(null, nr, null);
                  },
                ),
                ColorTextField(
                  textColor: textColor,
                  argbcolor: Colors.blue,
                  label: 'Blue',
                  editedCallback: (value) {
                    int nr = int.tryParse(value) ?? 0;
                    updateColor(null, null, nr);
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  void updateColor([int? r, int? g, int? b]) {
    if (r == null && g == null && b == null) {
      setState(() {
        triggered = true;
        bgcolor = randomizeColor();
        textColor = invertColor(bgcolor);
      });
    } else {
      setState(() {
        triggered = true;
        bgcolor = Color.fromARGB(
          255,
          r ?? (bgcolor.r * 255).round(),
          g ?? (bgcolor.g * 255).round(),
          b ?? (bgcolor.b * 255).round(),
        );
        textColor = invertColor(bgcolor);
      });
    }
  }
}

Color randomizeColor() {
  return Color.fromARGB(
    255,
    Random().nextInt(256),
    Random().nextInt(256),
    Random().nextInt(256),
  );
}

Color invertColor(Color color) {
  return Color.fromARGB(
    255,
    255 - (color.r * 255).round(),
    255 - (color.g * 255).round(),
    255 - (color.b * 255).round(),
  ); // <-- Invert Color from background, needs to be rounded since new Flutter Color System implements r, g, b values as doubles ranging 0-1
}
