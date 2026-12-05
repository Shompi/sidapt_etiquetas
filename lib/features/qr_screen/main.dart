import 'package:material_ui/material_ui.dart';
import 'package:sidapt_etiquetas/features/qr_screen/qr_code.dart';

class MyCustomFormWithQr extends StatefulWidget {
  const MyCustomFormWithQr({super.key});

  @override
  State<MyCustomFormWithQr> createState() => _MyCustomFormWithQrState();
}

class _MyCustomFormWithQrState extends State<MyCustomFormWithQr> {
  String _qrData = "";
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
      padding: .directional(top: 32, bottom: 32),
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
          Column(
            spacing: 32,
            children: [
              Form(
                child: Padding(
                  padding: .directional(start: 32),
                  child: SizedBox(
                    width: 800,
                    child: TextFormField(
                      onChanged: logFormChange,
                      textCapitalization: TextCapitalization.characters,
                      controller: _textController,
                      style: TextStyle(fontSize: 32),
                      decoration: const InputDecoration(
                        hintText: "DES1234;01/01/2027;ABCD1234",
                        hintStyle: TextStyle(
                          color: Color.fromARGB(200, 100, 100, 100),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              FilledButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).clearMaterialBanners();

                  ScaffoldMessenger.of(context).showMaterialBanner(
                    MaterialBanner(
                      content: Text(
                        "Código Guardado.",
                        style: TextStyle(fontWeight: .bold, fontSize: 24),
                      ),
                      actions: <Widget>[
                        MaterialButton(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          child: Text(
                            "OK!",
                            style: TextStyle(fontWeight: .bold, fontSize: 16),
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(context)
                                .hideCurrentMaterialBanner();
                          },
                        ),
                      ],
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisSize: .min,
                    spacing: 8,
                    children: [
                      Icon(Icons.save_alt, size: 32),
                      Text(
                        "Guardar",
                        textAlign: .center,
                        style: TextStyle(fontSize: 32),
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
