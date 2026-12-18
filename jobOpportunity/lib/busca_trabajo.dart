import 'package:cupertino_range_slider_improved/cupertino_range_slider.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:jobopportunity/experiencias.dart';
import 'package:jobopportunity/trabajo_encontrado.dart';

class busca_trabajo extends StatefulWidget {
  const new({super.key});

  @override
  State<busca_trabajo> createState() => _busca_trabajoState();
}

final job_controlador = TextEditingController();

class _busca_trabajoState extends State<busca_trabajo> {
  String _datos = "";
  bool _esRemoto = false;
  final List<experiencia> _experienciasDisponibles = [
    experiencia(nombre: "Flutter"),
    experiencia(nombre: "Android"),
    experiencia(nombre: "IOS"),
  ];
  double _minValue = 0;
  double _maxValue = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          CupertinoFormSection.insetGrouped(
            children: [
              CupertinoTextFormFieldRow(
                controller: job_controlador,
                prefix: const Text('Job Title  '),
                placeholder: "Job Title",
                validator: (String? value) {
                  return value == null ? "Trabajo obligatorio" : null;
                },
                autovalidateMode: .always,
                onSaved: (newValue) => _datos = newValue!,
              ),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 30),
                      child: Text("Remoto"),
                    ),
                  ),
                  CupertinoSwitch(
                    value: _esRemoto,
                    onChanged: (bool value) {
                      setState(() {
                        _esRemoto = value;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
          Center(child: Text("Coding experience in")),
          ListView.builder(
            shrinkWrap: true,
            itemCount: _experienciasDisponibles.length,
            itemBuilder: (BuildContext context, int index) {
              return Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.only(left: 40),
                      child: Text(_experienciasDisponibles[index].nombre),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 40),
                    child: CupertinoCheckbox(
                      value: _experienciasDisponibles[index].tienesExperiencia,
                      onChanged: (value) {
                        setState(() {
                          _experienciasDisponibles[index].tienesExperiencia =
                              value!;
                        });
                      },
                    ),
                  ),
                ],
              );
            },
          ),
          Center(child: Text("Salary")),
          Row(
            children: [
              Expanded(
                child: CupertinoRangeSlider(
                  minValue: _minValue,
                  maxValue: _maxValue,
                  min: 0,
                  max: 100,
                  onMaxChanged: (maxValue) {
                    setState(() {
                      _maxValue = maxValue;
                    });
                  },
                  onMinChanged: (minValue) {
                    setState(() {
                      _minValue = minValue;
                    });
                  },
                ),
              ),
            ],
          ),
          CupertinoButton.filled(
            child: const Text("Entrar"),
            onPressed: () {
              Navigator.push(
                context,
                CupertinoPageRoute(
                  builder: (context) => trabajo_encontrado(
                    trabajo: job_controlador.text,
                    isRemoto: _esRemoto,
                    experiencias: _experienciasDisponibles,
                    min_salario: _minValue,
                    max_salario: _maxValue,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
