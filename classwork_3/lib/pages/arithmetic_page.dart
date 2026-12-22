import 'package:material_ui/material_ui.dart';
import '../widgets/input_field.dart';

class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});
  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final _formKey = GlobalKey<FormState>();
  final _a = TextEditingController();
  final _b = TextEditingController();
  String result = '';

  void calculate() {
    if (!_formKey.currentState!.validate()) return;
    final x = double.parse(_a.text);
    final y = double.parse(_b.text);
    setState(() => result =
        'Add: ${x + y}\nSubtract: ${x - y}\nMultiply: ${x * y}\n'
        'Divide: ${y == 0 ? "not possible" : x / y}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          inputField(_a, 'First number'),
          inputField(_b, 'Second number'),
          ElevatedButton(onPressed: calculate, child: const Text('Calculate')),
          Text(result, style: const TextStyle(fontSize: 22)),
        ]),
      ),
    );
  }
}