enum Skill { FLUTTER, DART, OTHER }

class Employee {
  final String _name;
  final double _baseSalary;
  final List<Skill> _skills;
  final int _yearsOfExperience;

  Employee(this._name, this._baseSalary, this._yearsOfExperience)
      : _skills = const [];

  Employee.mobileDeveloper({
    required String name,
    required double baseSalary,
    required int yearsOfExperience,
  }) :
    _name = name,
    _baseSalary = baseSalary,
    _yearsOfExperience = yearsOfExperience,
    _skills = const [Skill.FLUTTER, Skill.DART];

  String get name => _name;
  double get baseSalary => _baseSalary;
  List<Skill> get skills => List.unmodifiable(_skills);
  int get yearsOfExperience => _yearsOfExperience;

  void printDetails() {
    print('Employee: $name, Base Salary: \$${baseSalary}, yearsOfExperience: $yearsOfExperience');
  }

 void computeSalary() {
    if (_skills == Skill.FLUTTER) {
      print(
        ' total salary is ${_baseSalary + 5000 + (yearsOfExperience * 2000)}',
      );
    } else if (_skills == Skill.DART) {
      print(
        ' total salary is ${_baseSalary + 3000 + (yearsOfExperience * 2000)}',
      );
    } else {
      print(
        ' total salary is ${_baseSalary + 1000 + (yearsOfExperience * 2000)}',
      );
    }
    
  }
}

class Address {
  final String _street;
  final String _city;
  final int _zipCode;

  Address(this._street, this._city, this._zipCode);

  void printResult() {
    print('Street: $street, City: $city, Zip Code : $zipCode');
  }

  String get street => _street;
  String get city => _city;
  int get zipCode => _zipCode;
}


void main() {

  final emp1 = Employee('Sokea', 40000, 3);
  emp1.printDetails();
  emp1.computeSalary();

  final emp2 = Employee.mobileDeveloper(
    name: 'Ronan',
    baseSalary: 40000,
    yearsOfExperience: 4,
  );
  emp2.printDetails();
  emp2.computeSalary();


  final addr1 = Address('Street 101', 'Phnom Penh', 12000);
  addr1.printResult();
}

