import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  // No-argument constructor with default values + parameterized constructor
  GeometricObject({this.color = 'white', this.filled = false});

  @override
  String toString() {
    return 'GeometricObject: color = $color, filled = $filled';
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;


  Triangle({
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
    super.color,
    super.filled,
  });

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  double getArea() {
    double s = getPerimeter() / 2.0;
    double areaSquared = s * (s - side1) * (s - side2) * (s - side3);
    return areaSquared > 0 ? sqrt(areaSquared) : 0.0;
  }

  @override
  String toString() {
    return 'Triangle: side1 = $side1, side2 = $side2, side3 = $side3';
  }
}

class Rectangle extends GeometricObject {
  double height;
  double width;



  this.width = 1.0,
  this.height = 1.0,
  super.color,
  super.filled,
});



Rectangle.withDetails(
this.width,
this.height,
String color,
bool filled,
) : super(color: color, filled: filled);

double getArea() {
return width * height;
}

double getPerimeter() {
return 2 * (width + height);
}

@override
String toString() {
return 'Rectangle: height = $height, width = $width';
}
}

void main() {
var defaultTri = Triangle();
print(defaultTri);
print('Area: ${defaultTri.getArea()}, Perimeter: ${defaultTri.getPerimeter()}');

var customRect = Rectangle(width: 4.0, height: 5.0, color: 'blue', filled: true);
print(customRect);
print('Area: ${customRect.getArea()}, Perimeter: ${customRect.getPerimeter()}');
}




///exersice 2

class Person {
String name;
String address;

Person(this.name, this.address);

@override
String toString() {
return '$name($address)';
}
}

class Student extends Person {
int numCourses = 0;
List<String> courses = [];
List<int> grades = [];

Student(super.name, super.address);

@override
String toString() {
return 'Student: ${super.toString()}';
}

void addCourseGrade(String course, int grade) {
courses.add(course);
grades.add(grade);
numCourses = courses.length;
}

void printGrades() {
for (int i = 0; i < courses.length; i++) {
print('${courses[i]}: ${grades[i]}');
}
}

double getAverageGrades() {
if (grades.isEmpty) return 0.0;
int sum = grades.reduce((a, b) => a + b);
return sum / grades.length;
}
}

class Teacher extends Person {
int numCourses = 0;
List<String> courses = [];

Teacher(super.name, super.address);

@override
String toString() {
return 'Teacher: ${super.toString()}';
}

// Returns false if the course already exists
bool addCourse(String course) {
if (courses.contains(course)) {
return false;
}
courses.add(course);
numCourses = courses.length;
return true;
}

// Returns false if the course does not exist
bool removeCourse(String course) {
if (!courses.contains(course)) {
return false;
}
courses.remove(course);
numCourses = courses.length;
return true;
}
}

void main() {
var student = Student('Ali', 'Cairo');
student.addCourseGrade('Dart', 95);
student.addCourseGrade('Flutter', 88);
print(student);
student.printGrades();
print('Average: ${student.getAverageGrades()}');

var teacher = Teacher('Mona', 'Giza');
print(teacher);
print('Added Dart: ${teacher.addCourse("Dart")}');
print('Added Dart again: ${teacher.addCourse("Dart")}');
print('Removed Flutter: ${teacher.removeCourse("Flutter")}');
print('Removed Dart: ${teacher.removeCourse("Dart")}');
}


///exersice


String color;

Shape(this.color);

double getArea();

@override
String toString();
}

class Rectangle extends Shape {
int length;
int width;

Rectangle(this.length, this.width, super.color);

@override
double getArea() {
return (length * width).toDouble();
}

@override
String toString() {
return 'Rectangle (color: $color, length: $length, width: $width)';
}
}

class Triangle extends Shape {
int base;
int height;

Triangle(this.base, this.height, super.color);

@override
double getArea() {
return 0.5 * base * height;
}

@override
String toString() {
return 'Triangle (color: $color, base: $base, height: $height)';
}
}

void main() {

List<Shape> shapes = [
Rectangle(6, 4, 'red'),
Triangle(10, 5, 'green'),
];

for (var shape in shapes) {
print('$shape -> Area: ${shape.getArea()}');
}
}