import 'package:material_ui/material_ui.dart';
import 'package:pretty_qr_code/pretty_qr_code.dart';

class QrCodeGenerator extends StatefulWidget {
  const QrCodeGenerator({super.key, required this.data, this.size});

  final String data;
  final double? size;

  @override
  State<QrCodeGenerator> createState() => _QrCodeGeneratorState();
}

class _QrCodeGeneratorState extends State<QrCodeGenerator> {

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.size ?? 200.0,
      child: PrettyQrView.data(
        key: ValueKey(widget.data),
        data: widget.data,
        errorCorrectLevel: QrErrorCorrectLevel.M,
        decoration: const PrettyQrDecoration(
          background: Colors.white,
          quietZone: PrettyQrModulesQuietZone(4),
          image: PrettyQrDecorationImage(image: AssetImage("./lib/images/logo.png")),
          shape: PrettyQrSquaresSymbol(
            color: Colors.black,
          )
        )
      ),
    );
  }
}
