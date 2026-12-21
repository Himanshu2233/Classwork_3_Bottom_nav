import 'package:class_work3/model/student.dart';
import 'package:material_ui/material_ui.dart';

class StudentListView extends StatelessWidget {
  const new({super.key, required this.lstStudents, required this.onDelete});

  final List<Student> lstStudents;
  final void Function(int index) onDelete;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        separatorBuilder: (context, index) {
          return const Divider(thickness: 5);
        },
        itemCount: lstStudents.length,
        itemBuilder: ((context, index) {
          return ListTile(
            leading: const Icon(Icons.abc_outlined),
            title: Text(
              '${lstStudents[index].fname} ${lstStudents[index].lname}',
            ),
            subtitle: Text(lstStudents[index].city),
            trailing: IconButton(
              onPressed: () => onDelete(index),
              icon: const Icon(Icons.delete),
            ),
          );
        }),
      ),
    );
  }
}
