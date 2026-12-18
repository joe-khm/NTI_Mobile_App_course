import 'employee.dart';

class Developer extends Employee {
  String? programmingLanguage;

  Developer({required super.name, super.salary, this.programmingLanguage});

  @override
  void work() {
    print("Developer is writing code.");
  }
}
