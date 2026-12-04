// ignore: depend_on_referenced_packages
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:jobopportunity/experiencias.dart';

class trabajo_encontrado extends StatelessWidget {
  const trabajo_encontrado({
    super.key,
    required this._trabajo,
    required this._isRemoto,
    required this._experiencias,
    required this._min_salario,
    required this._max_salario,
  });

  final String _trabajo;
  final bool _isRemoto;
  final List<experiencia> _experiencias;
  final double _min_salario;
  final double _max_salario;

  String remotoString(bool isRemote) {
    return isRemote ? "100% remote" : "0% remote";
  }

  String obtener_nombre_experiencias(List<experiencia> exp) {
    String listaConcatenada = "";
    for (var experiencia in exp) {
      if (experiencia.tienesExperiencia) {
        listaConcatenada = "$listaConcatenada ${experiencia.nombre}";
      }
    }
    return listaConcatenada;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: .center,
      children: [
        Text(_trabajo),
        Text(remotoString(_isRemoto)),
        Text("Experience in ${obtener_nombre_experiencias(_experiencias)}"),
        Text(
          "Salary from ${_min_salario.toInt()}k to ${_max_salario.toInt()}k",
        ),
      ],
    );
  }
}
