import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';
import 'package:sidapt_etiquetas/features/qr_code.dart';

class MyCustomFormWithQr extends StatefulWidget {
  const MyCustomFormWithQr({super.key});

  @override
  State<MyCustomFormWithQr> createState() => _MyCustomFormWithQrState();
}

class _MyCustomFormWithQrState extends State<MyCustomFormWithQr> {
  String qrData = "0000-0000-0000";
  TextEditingController textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    textController.text = qrData;
  }

  void logFormChange(String d) {
    setState(() {
      qrData = d;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .all(16),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: .start,
            mainAxisAlignment: .spaceEvenly,
            children: [
              QrCodeGenerator(data: qrData, size: 400),
              Form(
                child: Padding(
                  padding: .directional(start: 32),
                  child: SizedBox(
                    width: 600,
                    child: TextFormField(
                      onChanged: logFormChange,
                      textCapitalization: TextCapitalization.characters,
                      controller: textController,
                      style: TextStyle(fontSize: 28),
                      decoration: const InputDecoration(labelText: 'DATA'),
                    ),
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
