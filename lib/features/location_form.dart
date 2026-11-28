import 'package:material_ui/material_ui.dart';
import 'package:sidapt_etiquetas/features/qr_code.dart';

class LocationForm extends StatefulWidget {
  const new({super.key});

  @override
  State<LocationForm> createState() => _LocationFormState();
}

class _LocationFormState extends State<LocationForm> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .all(16),
      child: Column(

        children: [
          Row(
            children: [
              QrCodeGenerator(title: "Código Pasillo", data: "0000-0000-0000"),
              Form(
                child: Padding(
                  padding: .all(12),
                  child: Wrap(
                    alignment: WrapAlignment.start,
                    children: [
                      SizedBox(
                        width: 500,
                        child: TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Enter your username',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
