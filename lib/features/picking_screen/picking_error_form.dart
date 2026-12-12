import 'package:material_ui/material_ui.dart';

import 'dart:developer';

enum PickingErrorEnum(final int value, final String description) {
  cantidad(0, "Error de Cantidad"),
  producto(1, "Producto Equivocado"),
  vencido(2, "Producto Caducado presente en Picking"),
}

enum RadioGroupPickingErrorValues(final int value) {
  faltan(0),
  sobran(1)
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
  PickingErrorEnum? _selectedErrorType;
  int? _selectedQuantityRadioGroupValue;

  void _submitPickingError() {
    if (_selectedErrorType == null) {
      return log("Selected option in Dropdown $_selectedErrorType");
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
            mainAxisAlignment: .spaceEvenly,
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
                  _selectedErrorType =;
                }),
              ),
              if (_selectedErrorType == PickingErrorEnum.cantidad.value)
                RadioGroup<int>(
                  onChanged: (value) {
                    setState(() {
                      _selectedQuantityRadioGroupValue = value;
                    });
                  },
                  child: Row(
                    children: [
                      ListTile(
                        title: Text("Faltan"),
                        leading: Radio(value: RadioGroupPickingErrorValues.faltan),
                      ),
                      ListTile(
                        title: Text("Sobran"),
                        leading: Radio(value: RadioGroupPickingErrorValues.sobran),
                      )
                    ],
                  ),
                ),
              TextFormField(
                maxLength: 128,
                textAlign: .start,
                textAlignVertical: .top,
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
