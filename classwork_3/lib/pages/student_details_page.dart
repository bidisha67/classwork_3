import 'package:material_ui/material_ui.dart';
import '../widgets/input_field.dart';

class StudentPage extends StatefulWidget {
  const StudentPage({super.key});
  @override
  State<StudentPage> createState() => _StudentPageState();
}

class _StudentPageState extends State<StudentPage> {
  final _formKey = GlobalKey<FormState>();
  final _fname = TextEditingController();
  final _lname = TextEditingController();
  String? city;
  final List<String> students = [];

  void addStudent() {
    if (!_formKey.currentState!.validate()) return;
    setState(() => students.add('${_fname.text} ${_lname.text}, $city'));
    _fname.clear();
    _lname.clear();
  }

  void deleteStudent(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Student'),
        content: const Text('Are you sure?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('No')),
          TextButton(
              onPressed: () {
                setState(() => students.removeAt(index));
                Navigator.pop(context);
              },
              child: const Text('Yes')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Details')),
      body: Form(
        key: _formKey,
        child: ListView(padding: const EdgeInsets.all(20), children: [
          inputField(_fname, 'First Name', number: false),
          inputField(_lname, 'Last Name', number: false),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'City'),
            items: ['Chitwan', 'Kathmandu', 'Pokhara']
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (value) => city = value,
            validator: (value) => value == null ? 'Please select a city' : null,
          ),
          const SizedBox(height: 20),
          ElevatedButton(onPressed: addStudent, child: const Text('Add Student')),
          for (int i = 0; i < students.length; i++)
            ListTile(
              title: Text(students[i]),
              trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => deleteStudent(i)),
            ),
        ]),
      ),
    );
  }
}