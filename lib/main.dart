import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        // AppBar
        appBar: AppBar(
          backgroundColor: Colors.blueGrey,
          title: Text(
            "Column and Row Layout",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 20,
            ),
          ),
          centerTitle: true,
        ),

        // Body
        body: Column(
          children: [
            SizedBox(height: 20),

            // First row (1, 2, 3)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildBox("1", Colors.red),
                SizedBox(width: 15),
                buildBox("2", Colors.green),
                SizedBox(width: 15),
                buildBox("3", Colors.blue),
              ],
            ),

            // Increased space before large container
            SizedBox(height: 40),

            // Large container
            Container(
              height: 80,
              width: 250,
              color: Colors.orange,
              child: Center(
                child: Text(
                  "Large Container",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            SizedBox(height: 30),

            // Last row (Left, Right)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildBox("Left", Colors.purple, width: 80, height: 40),
                SizedBox(width: 20),
                buildBox("Right", Colors.teal, width: 80, height: 40),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper box widget
  Widget buildBox(
    String text,
    Color color, {
    double width = 60,
    double height = 60,
  }) {
    return Container(
      height: height,
      width: width,
      color: color,
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
