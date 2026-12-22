import 'package:material_ui/material_ui.dart';
import '../widgets/input_field.dart';

class CirclePage extends StatefulWidget {
  const CirclePage({super.key});
  @override
  State<CirclePage> createState() => _CirclePageState();
}

class _CirclePageState extends State<CirclePage> {
  final _formKey = GlobalKey<FormState>();
  final _radius = TextEditingController();
  String result = '';

  void calculate() {
    if (!_formKey.currentState!.validate()) return;
    final r = double.parse(_radius.text);
    setState(() => result = 'Area: ${(3.1416 * r * r).toStringAsFixed(2)}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Area of Circle')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          inputField(_radius, 'Radius'),
          ElevatedButton(onPressed: calculate, child: const Text('Calculate')),
          Text(result, style: const TextStyle(fontSize: 22)),
        ]),
      ),
    );
  }
}