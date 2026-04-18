// Base class
class Employee {
  String name;
  double salary;

  Employee(this.name, this.salary);
}

// Subclass: Manager
class Manager extends Employee {
  String department;

  Manager(String name, double salary, this.department) : super(name, salary);

  void displayInfo() {
    print('----------------------------');
    print('Role       : Manager');
    print('Name       : $name');
    print('Salary     : \$${salary.toStringAsFixed(2)}');
    print('Department : $department');
  }
}

// Subclass: Developer
class Developer extends Employee {
  String programmingLanguage;

  Developer(String name, double salary, this.programmingLanguage) : super(name, salary);

  void displayInfo() {
    print('----------------------------');
    print('Role     : Developer');
    print('Name     : $name');
    print('Salary   : \$${salary.toStringAsFixed(2)}');
    print('Language : $programmingLanguage');
  }
}

void main() {
  Manager manager = Manager('Sarah Khan', 85000, 'Human Resources');
  Developer developer = Developer('Rafi Ahmed', 72000, 'Dart & Flutter');

  print('========== Employee Details ==========');
  manager.displayInfo();
  developer.displayInfo();
  print('----------------------------');
}