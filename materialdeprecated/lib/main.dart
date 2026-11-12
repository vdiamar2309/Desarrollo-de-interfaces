// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';

void main() {
  runApp(CupertinoEjemplo());
}

class CupertinoEjemplo extends StatelessWidget {
  const CupertinoEjemplo({super.key});

  @override
  Widget build(BuildContext context) {
    return buildCupertinoApp();
  }

  CupertinoApp buildCupertinoApp() {
    return const CupertinoApp(
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(brightness: Brightness.light),
      home: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          backgroundColor: Color.fromRGBO(255, 40, 0,1),
          middle: Text("Coloreame", style: TextStyle(color: CupertinoColors.black),),
        ),
        child: ScrollPrueba(),
      ),
    );
  }
}

class ScrollPrueba extends StatefulWidget {
  const ScrollPrueba({super.key});

  @override
  State<ScrollPrueba> createState() => _ScrollPruebaState();
}

class _ScrollPruebaState extends State<ScrollPrueba> {
  @override
  Widget build(BuildContext context) {
    return Column(children: []);
  }
}
