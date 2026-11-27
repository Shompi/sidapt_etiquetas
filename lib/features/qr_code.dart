import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrCodeGenerator extends StatefulWidget {
  const QrCodeGenerator({super.key, required this.title, required this.data});

  final String title;
  final String data;

  @override
  State<QrCodeGenerator> createState() => _QrCodeGeneratorState();
}

class _QrCodeGeneratorState extends State<QrCodeGenerator> {
  late QrImage qrImage;

  @override
  void initState() {
    super.initState();

    final qrCode = QrCode(8, QrErrorCorrectLevel.Q)..addData("000000");

    qrImage = QrImage(qrCode);
  }

  @override
  Widget build(BuildContext context) {
    return PrettyQrView(
      qrImage: qrImage,
      decoration: const PrettyQrDecoration(),
    );
  }
}
