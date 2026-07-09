void main() {
  Person person = Person();
  person.name = "Ahmad";
  person.age = 23;
  person.address = "Bahawalpur";
  person.data();
}

class Person {
  String? name;
  int? age;
  String? address;

  void data() {
    print("My name is $name");
    print("My name is $age");
    print("My name is $address");
  }
}
