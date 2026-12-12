import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sidapt_etiquetas/features/picking_screen/api_helper.dart';
import 'package:sidapt_etiquetas/features/picking_screen/picking_error_form.dart';

class PickingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<PickingScreen> createState() => _PickingScreenState();
}

class _PickingScreenState extends State<PickingScreen> {
  bool _loading = false;
  String? _error;
  List<ApiPicking>? _items;

  final ScrollController _pickingInfoScrollController = ScrollController();
  final TextEditingController _pickingSearchTextController =
      TextEditingController();

  Future<void> _getPickingInformation(String picking) async {
    final int? pickingId = int.tryParse(picking);

    if (pickingId == null) {
      setState(
        () => _error = "Error al intentar convertir el número de picking.",
      );
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final result = await SidaptApi.getListaDePicking(pickingId);

      if (!mounted) return;

      setState(() {
        _items = result;
        _error = result == null
            ? "No se pudo cargar los datos del picking $pickingId"
            : null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _error = "Error de conexión $e");
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _pickingInfoScrollController.dispose();
    _pickingSearchTextController.dispose();
    super.dispose();
  }

  Widget _buildBody() {
    if (_loading) return const Center(child: CircularProgressIndicator());

    if (_error != null) {
      return Center(
        child: Text(
          _error!,
          style: TextStyle(
            fontSize: 64,
            fontWeight: .bold,
            color: Colors.blueGrey,
          ),
        ),
      );
    }

    if (_items == null) {
      return const Center(
        child: Text(
          "Comienza buscando un Picking...",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 64,
            color: Colors.blueGrey,
          ),
        ),
      );
    }

    if (_items!.isEmpty) {
      return const Center(
        child: Text(
          "La API no devolvió resultados.",
          style: TextStyle(
            fontWeight: .bold,
            fontSize: 64,
            color: Colors.blueGrey,
          ),
        ),
      );
    }

    return Scrollbar(
      controller: _pickingInfoScrollController,
      child: ListView.builder(
        padding: EdgeInsets.only(right: 16),
        controller: _pickingInfoScrollController,
        itemCount: _items!.length,
        /*separatorBuilder: (context, index) => Padding(
          padding: const EdgeInsets.all(8.0),
          child: Divider(color: Colors.blueGrey),
        ), */
        itemBuilder: (context, i) {
          final item = _items![i];

          return Row(
            mainAxisSize: .min,
            mainAxisAlignment: .center,
            children: [
              Expanded(
                child: Card(
                  borderOnForeground: true,
                  clipBehavior: .hardEdge,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(20.0),
                      bottomRight: Radius.circular(20.0),
                    ),
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: i % 2 == 0 ? Colors.blue : Colors.green,
                          width: 5,
                        ),
                      ),
                    ),
                    child: ListTile(
                      contentPadding: .symmetric(horizontal: 24),
                      tileColor: i % 2 == 0
                          ? const Color.fromARGB(17, 33, 149, 243)
                          : const Color.fromARGB(17, 76, 175, 79),
                      title: Row(
                        spacing: 0,
                        children: [
                          SizedBox(
                            width: 40,
                            child: Text(
                              (i + 1).toString(),
                              textAlign: .end,
                              style: TextStyle(fontSize: 28),
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: item.codigo,
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: Colors.blueGrey,
                                      ),
                                    ),
                                    TextSpan(text: " "),
                                    TextSpan(
                                      text: item.descripcion,
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: .bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: .min,
                        mainAxisAlignment: .spaceBetween,
                        spacing: 12,
                        children: [
                          Text(
                            "P: ${item.pickeado}",
                            style: TextStyle(fontWeight: .normal, fontSize: 24),
                          ),
                          VerticalDivider(),
                          Text(
                            "T: ${item.cantidadTotal}",
                            style: TextStyle(fontWeight: .normal, fontSize: 24),
                          ),
                        ],
                      ),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (a) => PickingErrorForm(
                            code: item.codigo,
                            description: item.descripcion,
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(
          bottom: 16,
          top: 48,
          left: 50,
          right: 50,
        ),
        child: Column(
          spacing: 32,
          children: [
            Row(
              mainAxisAlignment: .spaceBetween,
              crossAxisAlignment: .start,
              children: [
                Row(
                  spacing: 20,
                  children: [
                    Icon(Icons.search, size: 32),
                    SizedBox(
                      width: 250,
                      child: TextField(
                        controller: _pickingSearchTextController,
                        maxLength: 10,
                        style: TextStyle(fontWeight: .bold, fontSize: 24),
                        onSubmitted: (value) => _getPickingInformation(value),
                        keyboardType: .numberWithOptions(
                          decimal: false,
                          password: false,
                          signed: false,
                        ),
                        decoration: InputDecoration(
                          hintText: "N° de Picking",
                          hintStyle: TextStyle(color: Colors.blueGrey),
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    if (_items != null)
                      Text(
                        _items?[0].responsable ?? "",
                        style: TextStyle(fontSize: 32, fontWeight: .bold),
                      ),
                    SelectableText(
                      "PICKING ${_items?[0].listaPicking ?? "-"}",
                      selectionColor: Colors.blueGrey.shade800,
                      style: TextStyle(
                        fontWeight: .bold,
                        fontSize: 24,
                        color: Colors.blueGrey,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if (_items?[0].cliente != null)
              Align(
                alignment: .centerLeft,
                child: Text(
                  _items![0].cliente,
                  textAlign: .start,
                  style: TextStyle(
                    fontWeight: .bold,
                    fontSize: 32,
                    color: Colors.white70,
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
    );
  }
}
