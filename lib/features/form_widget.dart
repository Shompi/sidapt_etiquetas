import 'package:material_ui/material_ui.dart';
import 'package:sidapt_etiquetas/features/qr_code.dart';

class MyCustomFormWithQr extends StatefulWidget {
  const MyCustomFormWithQr({super.key});

  @override
  State<MyCustomFormWithQr> createState() => _MyCustomFormWithQrState();
}

class _MyCustomFormWithQrState extends State<MyCustomFormWithQr> {
  String _qrData = "0000-0000-0000";
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _textController.text = _qrData;
  }

  void logFormChange(String d) {
    setState(() {
      _qrData = d;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .directional(top: 12, bottom: 32),
      child: Column(
        crossAxisAlignment: .center,
        mainAxisAlignment: .spaceBetween,
        spacing: 64,
        children: [
          Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .center,
            children: [
              Icon(Icons.arrow_right, size: 200),
              QrCodeGenerator(data: _qrData, size: 300),
              Icon(Icons.arrow_left, size: 200),
            ],
          ),
          Form(
            child: Padding(
              padding: .directional(start: 32),
              child: SizedBox(
                width: 600,
                child: TextFormField(
                  onChanged: logFormChange,
                  textCapitalization: TextCapitalization.characters,
                  controller: _textController,
                  style: TextStyle(fontSize: 28),
                  decoration: const InputDecoration(labelText: 'DATA'),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
