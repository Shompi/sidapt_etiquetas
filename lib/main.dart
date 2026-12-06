import 'package:material_ui/material_ui.dart';
import 'package:sidapt_etiquetas/features/picking_screen/main.dart';
import 'package:sidapt_etiquetas/features/qr_screen/main.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SIDAPT Dashboard',

      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: Colors.lightBlue,
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  static final List<String> _appBarTitles = <String>[
    "Generador de QR",
    "Módulo de Picking",
  ];

  int _selectedIndex = 0;
  String _appBarTitle = _appBarTitles[0];
  // Pages
  static const List<Widget> _screensList = <Widget>[
    MyCustomFormWithQr(),
    PickingScreen(),
  ];

  static const DrawerHeader sidaptDrawerHeader = DrawerHeader(
    padding: .all(0),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: Colors.blueAccent)),
    ),
    child: Row(
      spacing: 32,
      mainAxisAlignment: .center,
      children: [
        SizedBox(
          height: 80,
          child: Image(image: AssetImage("./lib/images/logo.png")),
        ),
        Text(
          "Menú",
          textAlign: .center,
          style: TextStyle(fontWeight: .bold, fontSize: 32),
        ),
      ],
    ),
  );

  void _updateDrawerSelectedIndex(int idx) {
    // print("Updating selected index to $idx");
    setState(() {
      _selectedIndex = idx;
      _appBarTitle = _appBarTitles[idx];
    });
    // print("Index updated to $_selectedIndex");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(_appBarTitle, style: TextStyle(fontWeight: .bold)),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            sidaptDrawerHeader,
            ListTile(
              leading: Icon(Icons.qr_code, size: 32),
              title: Text(
                "Generador de QR",
                textAlign: .start,
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),
              onTap: () {
                _updateDrawerSelectedIndex(0);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: Icon(Icons.list_alt, size: 32),
              title: Text(
                "Revisión de Picking",
                textAlign: .start,
                style: TextStyle(fontWeight: .bold, fontSize: 20),
              ),
              onTap: () {
                _updateDrawerSelectedIndex(1);
                Navigator.pop(context);
              }
            ),
          ],
        ),
      ),
      body: Center(child: _screensList[_selectedIndex]),
    );
  }
}
