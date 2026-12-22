import 'package:material_ui/material_ui.dart';
import '../widgets/input_field.dart';

class InterestPage extends StatefulWidget {
  const InterestPage({super.key});
  @override
  State<InterestPage> createState() => _InterestPageState();
}

class _InterestPageState extends State<InterestPage> {
  final _formKey = GlobalKey<FormState>();
  final _p = TextEditingController();
  final _t = TextEditingController();
  final _r = TextEditingController();
  String result = '';

  void calculate() {
    if (!_formKey.currentState!.validate()) return;
    final si = double.parse(_p.text) *
        double.parse(_t.text) *
        double.parse(_r.text) /
        100;
    setState(() => result = 'Simple Interest: $si');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Simple Interest')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          inputField(_p, 'Principal'),
          inputField(_t, 'Time (years)'),
          inputField(_r, 'Rate (%)'),
          ElevatedButton(onPressed: calculate, child: const Text('Calculate')),
          Text(result, style: const TextStyle(fontSize: 22)),
        ]),
      ),
    );
  }
}