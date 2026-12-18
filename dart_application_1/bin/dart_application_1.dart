import 'designer.dart';
import 'developer.dart';
import 'employee.dart';
import 'person.dart';

void howtowork(Employee e) {
  e.work();
}

void main() {
  Employee employee = Employee(name: "John Doe", salary: 50000);
  Employee developer = Developer(
    name: "Alice Smith",
    salary: 70000,
    programmingLanguage: "Dart",
  );
  Designer designer = Designer(
    name: "Bob Johnson",
    salary: 60000,
    designTool: "Adobe Photoshop",
  );

  howtowork(employee);
  howtowork(developer);
  howtowork(designer);
}
