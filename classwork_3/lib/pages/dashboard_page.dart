import 'package:material_ui/material_ui.dart';
import 'arithmetic_page.dart';
import 'area_of_circle_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    Widget card(String title, IconData icon, MaterialColor color, Widget page) {
      return Card(
        color: color.shade600,
        child: ListTile(
          contentPadding: const EdgeInsets.all(20),
          leading: Icon(icon, size: 40, color: Colors.white),
          title: Text(title,
              style: const TextStyle(fontSize: 22, color: Colors.white)),
          onTap: () => Navigator.push(
              context, MaterialPageRoute(builder: (context) => page)),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        card('Arithmetic', Icons.calculate, Colors.blue, const ArithmeticPage()),
        card('Area of Circle', Icons.circle_outlined, Colors.orange, const CirclePage()),
        card('Simple Interest', Icons.percent, Colors.green, const InterestPage()),
        card('Student Details', Icons.person, Colors.pink, const StudentPage()),
      ]),
    );
  }
}