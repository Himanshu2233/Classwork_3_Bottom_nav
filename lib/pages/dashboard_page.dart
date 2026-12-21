import 'package:class_work3/pages/area_of_circle_page.dart';
import 'package:class_work3/pages/arithmetic_page.dart';
import 'package:class_work3/pages/simple_interest_page.dart';
import 'package:class_work3/pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  List<Widget> lstBottomScreen = [
    const AreaOfCirclePage(),
    const ArithmeticPage(),
    const SimpleInterestPage(),
    const StudentDetailsPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text("Dashboard"), centerTitle: true),
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle_outlined),
            label: "Area",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_rounded),
            label: "Arithmetic",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent_rounded),
            label: "Simple Interest",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Student"),
        ],
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
