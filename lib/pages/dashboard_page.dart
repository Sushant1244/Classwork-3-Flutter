
import 'package:material_ui/material_ui.dart';
import 'arithmetic_page.dart';
import 'circle_area_page.dart';
import 'simple_interest_page.dart';
import 'student_details_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5FF),
      appBar: AppBar(
        title: const Text('Classwork 3'),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 2,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Text(
              'Dashboard',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 25),

            dashboardButton(
              context,
              'Arithmetic',
              Icons.calculate,
              const ArithmeticPage(),
              Colors.blue,
            ),

            dashboardButton(
              context,
              'Area of Circle',
              Icons.circle_outlined,
              const CircleAreaPage(),
              Colors.teal,
            ),

            dashboardButton(
              context,
              'Simple Interest',
              Icons.money,
              const SimpleInterestPage(),
              Colors.orange,
            ),

            dashboardButton(
              context,
              'Student Details',
              Icons.people,
              const StudentDetailsPage(),
              Colors.purple,
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardButton(
    BuildContext context,
    String title,
    IconData icon,
    Widget page,
    Color buttonColor,
  ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 15),

      child: ElevatedButton.icon(
        icon: Icon(icon),
        label: Text(title),

        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.all(18),
          backgroundColor: buttonColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => page,
            ),
          );
        },
      ),
    );
  }
}
