// ignore: depend_on_referenced_packages, file_names
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:jobopportunity/pantalla_inicio.dart';
void main() {
  runApp(const app());
}

class app extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      theme: const CupertinoThemeData(brightness: .light ),
      home: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          automaticBackgroundVisibility: false,
          backgroundColor: Color.fromRGBO(56, 144, 122, 1),
          middle: Text("Sharing opportunities",style: TextStyle(color: CupertinoColors.white),
          ),
        ),
         backgroundColor: CupertinoColors.white,
        child: pantalla_inicio(),
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
