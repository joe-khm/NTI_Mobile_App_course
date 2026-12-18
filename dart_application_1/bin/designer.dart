import 'employee.dart';

class Designer extends Employee {
  String? designTool;

  Designer({required super.name, super.salary, this.designTool});

  @override
  void work() {
    print("Designer is designing.");
  }
}
