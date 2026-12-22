import 'package:material_ui/material_ui.dart';

Widget inputField(TextEditingController controller, String label,
    {bool number = true}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 20),
    child: TextFormField(
      controller: controller,
      keyboardType: number ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(labelText: label),
      validator: (value) {
        if (value == null || value.isEmpty) return 'Please enter $label';
        if (number && double.tryParse(value) == null) return 'Enter a number';
        return null;
      },
    ),
  );
}