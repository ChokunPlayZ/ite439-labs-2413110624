String tag({required String name, String grade = 'B'}) => '$name ($grade)';

double area(double w, double h) => w* h;
bool isPass(int score) => score >= 50;

void main() {
  print(isPass(72));
  print(area(3,4));
  print(tag(name: 'Yanavut', grade: 'A'));
  print(tag(name: 'Chokun'));
}