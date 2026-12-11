import 'package:flutter/material.dart';

void main() {
  runApp(const godzilla());
}

class godzilla extends StatelessWidget {
  const godzilla({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('GOZILLA 2'),
          backgroundColor: Colors.green[800],
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.asset("assets/images/Godzilla.png", fit: .cover),
            ),

            Column(
              crossAxisAlignment: .center,
              children: [
                Text(
                  "Godzilla",
                  style: TextStyle(
                    color: Colors.lightBlueAccent,
                    fontWeight: .bold,
                    fontSize: 100,
                  ),
                ),
                Text("THE KING OF MONSTERS"),
                Text(
                  "The Legendary Titan Godzilla Returns To Face His Greatest"
                  "Challenge Yet - Three Ancient Super-Species Known As The Titans,"
                  "Awakened and Vying For Dominance . Only Godzilla can stand"
                  "Against Them, But To Restore Order And Save Humanity.He May"
                  "Need The Help Of Other Legendary Creatures,Like Mythical"
                  "Mothra And The Fiery Rodan. Prepare For A Spectacular Clash Of"
                  "Titans As The Fate Of The World Hangs In The Balance.",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
