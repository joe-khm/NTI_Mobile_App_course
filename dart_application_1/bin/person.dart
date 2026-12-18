class Person {
  int? id;
  String? name;
  int? _age;

  set age(int age) {
    if (age > 0) {
      _age = age;
    }
  }

  int get age => _age ?? 0;

  Person(this.id);
  Person.second(this.id, this.name, int age) {
    this.age = age;
  }
}
