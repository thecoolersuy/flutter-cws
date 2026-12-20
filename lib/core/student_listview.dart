import 'package:classwork_three/models/student_model.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class StudentListView extends StatefulWidget {
  const new({super.key, required this.listOfStudents});

  final List<Student> listOfStudents;

  @override
  State<StudentListView> createState() => _StudentListViewState();
}

class _StudentListViewState extends State<StudentListView> {
  void _showDeleteDialog(int index) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text("Delete Student?"),
          content: Text('Are you sure you want to delete?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: Text("No"),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  widget.listOfStudents.removeAt(index);
                });
                Navigator.of(dialogContext).pop();
              },
              child: Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return const Divider();
        },
        itemCount: widget.listOfStudents.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.supervised_user_circle),
            title: Text(
              '${widget.listOfStudents[index].fname} ${widget.listOfStudents[index].lname}',
              style: GoogleFonts.googleSansFlex(
                fontWeight: .w600,
                fontSize: 20,
              ),
            ),
            subtitle: Text(widget.listOfStudents[index].city),
            trailing: IconButton(
              onPressed: () => _showDeleteDialog(index),
              icon: Icon(Icons.delete),
            ),
          );
        },
      ),
    );
  }
}
