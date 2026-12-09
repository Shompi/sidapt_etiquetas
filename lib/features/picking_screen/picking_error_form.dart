import 'package:material_ui/material_ui.dart';

enum PickingError {
  cantidad,
  productoEquivocado,
  productoEnMalEstado,
  productoVencido,
}

class PickingErrorForm extends StatefulWidget {
  const PickingErrorForm({
    super.key,
    required this.code,
    required this.description,
  });

  final String code;
  final String description;

  @override
  State<PickingErrorForm> createState() => _PickingErrorFormState();
}

class _PickingErrorFormState extends State<PickingErrorForm> {
  void _submitPickingError() {}

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text("${widget.code} - ${widget.description}", textAlign: .center),
      content: Form(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 64),
          child: Column(
            children: [
              DropdownButtonFormField(
                enabled: true,
                hint: Text("Selecciona el tipo de error"),
                items: [
                  DropdownMenuItem(value: 0, child: Text("Error de Cantidad")),
                  DropdownMenuItem(value: 1, child: Text("Producto Equivocado")),
                ],
              ),
            ],
          ),
        ),
      ),
      actions: [
        Center(
          child: FilledButton(
            onPressed: () {},
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                spacing: 16,
                mainAxisAlignment: .center,
                mainAxisSize: .min,
                children: [
                  Icon(Icons.file_upload_sharp, size: 48),
                  Text(
                    "Enviar",
                    style: TextStyle(fontWeight: .bold, fontSize: 32),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
      backgroundColor: Colors.blueGrey.shade800,
    );
  }
}
