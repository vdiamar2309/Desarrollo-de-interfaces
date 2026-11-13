import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:marvel_heroes/l10n/app_localizations.dart';

class HeroStats extends StatelessWidget {
  const HeroStats({super.key, required this.power, required this.intelligence});

  final int power;
  final int intelligence;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      children: <Widget>[
        Chip(
          label: Column(
            children: [
              Row(
                children: [Text("${t.intelligence}: $intelligence ")],
              ),
              Row(children: [Text("${t.power}: $power")]),
            ],
          ),
        ),
      ],
    );
  }
}
