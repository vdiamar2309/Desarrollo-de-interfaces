import 'package:cat_game/home.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[300]
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: home(
        ),
      ),
    );
  }
}
