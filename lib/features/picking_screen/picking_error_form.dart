import 'package:material_ui/material_ui.dart';
import 'dart:developer';

enum PickingErrorEnum(final int value, final String description) {
  cantidad(0, "Error de Cantidad"),
  producto(1, "Producto Equivocado"),
  vencido(2, "Producto Caducado presente en Picking"),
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
  int? _selectedDropdownOption;

  void _submitPickingError() {

    if (_selectedDropdownOption == null) {
      return log("Selected option in Dropdown $_selectedDropdownOption");
    }

  }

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
                items: PickingErrorEnum.values
                    .map(
                      (item) => DropdownMenuItem(
                        value: item.value,
                        child: Text(item.description),
                      ),
                    )
                    .toList(),
                onChanged: (value) => setState(() {
                  _selectedDropdownOption = value;
                }),
              ),
            ],
          ),
        ),
      ),
      actions: [
        Center(
          child: FilledButton(
            onPressed: () => _submitPickingError(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                spacing: 16,
                mainAxisAlignment: .center,
                mainAxisSize: .min,
                children: [
                  Icon(Icons.file_upload_sharp, size: 32),
                  Text(
                    "Enviar",
                    style: TextStyle(fontWeight: .bold, fontSize: 24),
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
