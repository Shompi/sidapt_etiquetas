import 'package:material_ui/material_ui.dart';
import 'package:sidapt_etiquetas/features/form_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: Colors.lightBlue,
          brightness: Brightness.dark,
        ),
      ),
      home: const MyHomePage(title: 'Etiquetas'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;
  final String version = "1.0.2";

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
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
        title: Text(
          "${widget.title} - ${widget.version}",
          style: TextStyle(fontWeight: .bold),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              child: Row(
                mainAxisAlignment: .center,
                spacing: 8,
                children: [
                  Image(image: AssetImage("./lib/images/logo.png"), height: 64,),
                  Text("Menú"),
                ],
              ),
            ),
            ListTile(title: Text("QR")),
            ListTile(title: Text("Picking")),
          ],
        ),
      ),
      body: Center(child: MyCustomFormWithQr()),
    );
  }
}
