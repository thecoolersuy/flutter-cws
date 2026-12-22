import 'package:classwork_three/pages/area_of_circle_page.dart';
import 'package:classwork_three/pages/arithmetic_operation_page.dart';
import 'package:classwork_three/pages/simple_interest_page.dart';
import 'package:classwork_three/pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 1;

  List<Widget> bottomNavigationItems = [
    const AreaOfCirclePage(),
    const ArithmeticOperationPage(),
    const SimpleInterestPage(),
    const StudentDetailsPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: Text(
          "Dashboard Page",
          style: TextStyle(
            fontSize: 24,
            fontFamily: 'Google Sans Flex Bold',
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: bottomNavigationItems[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: .fixed,
        backgroundColor: Colors.deepOrange,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black,
        selectedLabelStyle: TextStyle(fontSize: 15, fontWeight: .w500),
        unselectedLabelStyle: TextStyle(fontSize: 15, fontWeight: .w500),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.circle, size: 35),
            label: "Area",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate, size: 35),
            label: "Arithmetic",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent, size: 35),
            label: "SimpleInterest",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person, size: 35),
            label: "Details",
          ),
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
