import 'package:cupertino_ui/cupertino_ui.dart';

class busca_trabajo extends StatefulWidget {
  const new({super.key});

  @override
  State<busca_trabajo> createState() => _busca_trabajoState();
}

final job_controlador = TextEditingController();

class _busca_trabajoState extends State<busca_trabajo> {
  String _datos = "";
  bool esRemoto = false;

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
                  Expanded(flex: 3, child: Padding(
                    padding: const EdgeInsets.only(left: 30),
                    child: Text("Remoto"),
                  )),
                  CupertinoSwitch(
                    value: esRemoto,
                    onChanged: (bool value) {
                      setState(() {
                        esRemoto = value;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
