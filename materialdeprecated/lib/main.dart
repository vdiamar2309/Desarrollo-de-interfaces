// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';

void main() {
  runApp(const CupertinoEjemplo());
}

class CupertinoEjemplo extends StatelessWidget {
  const CupertinoEjemplo({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      theme: CupertinoThemeData(brightness: Brightness.light),
      home: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: Text(
            "Coloreame",
            style: TextStyle(
              color: CupertinoColors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          backgroundColor: Color.fromRGBO(255, 40, 0, 1),
        ),
        child: Row(),
      ),
    );
  }
}

class SingleChildScrollViewExample extends StatelessWidget {
  const SingleChildScrollViewExample({super.key});

  @override
  Widget build(BuildContext context) {
    return
       LayoutBuilder(
        builder: (BuildContext context, BoxConstraints viewportConstraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: viewportConstraints.maxHeight,
              ),
              child: Column(
                mainAxisSize: .min,
                mainAxisAlignment: .spaceAround,
               children: [],
              ),
            ),
          );
        },
      );
  }
}

