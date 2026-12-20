import 'package:classwork_three/core/student_listview.dart';
import 'package:classwork_three/models/student_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class StudentDetailsPage extends StatefulWidget {
  const StudentDetailsPage({super.key});

  @override
  State<StudentDetailsPage> createState() => _StudentDetailsPageState();
}

class _StudentDetailsPageState extends State<StudentDetailsPage> {
  List<Student> listOfStudents = [];
  final dropdownItems = [
    DropdownMenuItem(value: 'MadhyapurThimi', child: Text("MadhyapurThimi")),
    DropdownMenuItem(value: 'Patan', child: Text("Patan")),
    DropdownMenuItem(value: 'Sohrakhutte', child: Text("Sohrakhutte")),
    DropdownMenuItem(value: 'Kathmandu', child: Text("Kathmandu")),
  ];

  final _fnameController = TextEditingController();
  final _lnameController = TextEditingController();
  String? selectedCity;

  @override
  void dispose() {
    _fnameController.dispose();
    _lnameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Padding(
        padding: .all(20),
        child: Column(
          children: [
            TextFormField(
              controller: _fnameController,
              decoration: InputDecoration(
                hintText: "Enter first name of the student",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            TextFormField(
              controller: _lnameController,
              decoration: InputDecoration(
                hintText: "Enter last name of the student",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField(
              items: dropdownItems,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Select city",
              ),
              onChanged: (value) {
                setState(() {
                  selectedCity = value;
                });
              },
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  Student student = Student(
                    fname: _fnameController.text.trim(),
                    lname: _lnameController.text.trim(),
                    city: selectedCity!,
                  );
                  setState(() {
                    listOfStudents.add(student);
                  });
                  debugPrint(listOfStudents.length.toString());
                },
                child: Text(
                  "Add Student",
                  style: GoogleFonts.googleSansFlex(
                    fontWeight: .w500,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            SizedBox(height: 40),
            listOfStudents.isEmpty
                ? const Text("No Data")
                : StudentListView(listOfStudents: listOfStudents),
          ],
        ),
      ),
    );
  }
}
