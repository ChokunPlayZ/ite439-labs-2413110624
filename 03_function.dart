// String greet(String name, int age) {
//   return 'Hi $name, age $age';
// }

String greet({required String name, int age = 21}) => 'Hi $name, age $age';

void main() {
  print(greet(name: 'Yanavut', age: 21));
}