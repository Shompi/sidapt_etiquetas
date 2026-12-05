import 'package:flutter/widgets.dart';

class PickingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<PickingScreen> createState() => _PickingScreenState();
}

class _PickingScreenState extends State<PickingScreen> {
  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Padding(padding: .all(32), child: Column(
        children: [
          Text(
            "Picking Screen",
            style: TextStyle(
              fontSize: 64,
            )
          )
        ],
      ),),
    );
  }
}