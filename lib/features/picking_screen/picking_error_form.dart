import 'package:material_ui/material_ui.dart';

class PickingErrorForm extends StatefulWidget {
  const new({super.key});

  @override
  State<PickingErrorForm> createState() => _PickingErrorFormState();
}

class _PickingErrorFormState extends State<PickingErrorForm> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      alignment: .center,
      child: SizedBox(
        height: 600,
        width: 600,
        child: Center(
          child: Column(
            children: [
              Text("Dialog!s")
            ],
          ),
        ),
      ),
    );
  }
}