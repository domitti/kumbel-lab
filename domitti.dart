import 'dart:io';

void main() {
  // stdout.write("Enter first num: ");
  // int a = int.parse(stdin.readLineSync()!);
  // stdout.write("Enter second num: ");
  // int b = int.parse(stdin.readLineSync()!);
  
  // stdout.write("LCM: ");
  // print(LCM(a, b));
  // stdout.write("GCD: ");
  // print(GRD(a, b));

  stdout.write("Enter first num: ");
  double a2 = double.parse(stdin.readLineSync()!);
  stdout.write("Enter second num: ");
  double b2 = double.parse(stdin.readLineSync()!);
  stdout.write("Evkalid steps: \n");
  print(Evkalid(a2, b2));


  // print('Enter number of rows and columns for 2D Matrix:');
  // int rows = int.parse(stdin.readLineSync()!);
  // int cols = int.parse(stdin.readLineSync()!);
  // matrix2D(rows, cols);

  // print('Enter height Triangle:');
  // int height = int.parse(stdin.readLineSync()!);
  // triangle(height);

  // print('Enter height & width of Christmas Tree:');
  // int treeHeight = int.parse(stdin.readLineSync()!);
  // int treeWidth = int.parse(stdin.readLineSync()!);
  // print('Enter symbol for Christmas Tree:');
  // String symbol = stdin.readLineSync()!;
  // christmasTree(treeHeight, treeWidth, symbol);
}

int LCM(int a, int b){
  if ((a < 1) || (b < 1) || (a > 1000001) || (b > 1000001)){
    print("Error! Write numbers > 0 and < 1000000");
    return 0;
  }

  int multipleA = 1;
  int multipleB = 1;
  int multiple = 1;
  bool isMultiple = true;

  for (int i = 2; isMultiple != false; i++){
    if (i % a == 0) {
      multipleA = i;
      // print(multipleA);
    }
    
    for (int j = 2; j <= multipleA; j++){
      if (j % b == 0) multipleB = j;
      // print(multipleB);

      if (multipleA == multipleB){
        multiple = multipleA;
        isMultiple = false;
      }
    }   
  }

  return multiple;
}

int GRD(int a, int b){
  if ((a < 1) || (b < 1) || (a > 1000001) || (b > 1000001)){
    print("Error! Write numbers > 0 and < 1000000");
    return 0;
  }

  int divisorA = 1;
  int divisorB = 1;
  int divisor = 1;
  bool isdivisor = true;

  for (int i = a; isdivisor != false; i--){
    if (a % i == 0) {
      divisorA = i;
      // print(divisorA);
    }
    
    for (int j = b; j >= divisorA; j--){
      if (b % j == 0) divisorB = j;
      // print(divisorB);

      if (divisorA == divisorB){
        divisor = divisorA;
        isdivisor = false;
      }
    }   
  }
  return divisor;
}

int Evkalid(double a, double b){
  if ((a < 1) || (b < 1) || (a > 1000001) || (b > 1000001)){
    print("Error! Write numbers > 0 and < 1000000");
    return 0;
  }

  int counter = 0;
  double remainder = b;
  double divisor = a;

  while (remainder >= 0){
    counter++;
    print("$counter : $divisor $remainder");
 
    if (divisor >= b)
      divisor %= b;

    a = b;
    remainder = a % divisor;
    b = remainder;

  }

  stdout.write("Quantity steps: ");
  return counter;

}

// void matrix2D(int rows, int cols) {
//   List<List<int>> matrix1 = [];
//   List<List<int>> matrix2 = [];

//   print('Enter values for Matrix #1:');
//   for (int i = 0; i < rows; i++) {
//     List<int> row = [];
//     for (int j = 0; j < cols; j++) {
//       int value = int.parse(stdin.readLineSync()!);
//       row.add(value);
//     }
//     matrix1.add(row);
//   }
//   print('Enter values for Matrix #2:');
//   for (int i = 0; i < rows; i++) {
//     List<int> row = [];
//     for (int j = 0; j < cols; j++) {
//       int value = int.parse(stdin.readLineSync()!);
//       row.add(value);
//     }
//     matrix2.add(row);
//   }

//   print('First matrix:');
//   for (int i = 0; i < rows; i++) {
//     for (int j = 0; j < cols; j++) {
//       stdout.write('${matrix1[i][j]} ');
//     }
//     print('');
//   }
//   print('Second matrix:');
//   for (int i = 0; i < rows; i++) {
//     for (int j = 0; j < cols; j++) {
//       stdout.write('${matrix2[i][j]} ');
//     }
//     print('');
//   }

//   print('Sum of matrices:');
//   for (int i = 0; i < rows; i++) {
//     for (int j = 0; j < cols; j++) {
//       int sum = matrix1[i][j] + matrix2[i][j];
//       stdout.write('$sum ');
//     }
//     print('');
//   }
// }

// void triangle(int height) {
//   int n = 1;
//   int space = height * 2;

//   for (int i = 0; i < height; i++) {
//     for (int j = 0; j < space; j++) {
//       stdout.write('  ');
//     }
//     for (int k = 0; k < n; k++) {
//       stdout.write('+ ');
//     }
//     print('');
//     n += 2;
//     space--;
//   }
// }

// void christmasTree(int height, int width, String symbol) {
//   int n = 1;
//   int space = height * width;

//   for (int i = 1; i <= height; i++) {
//     for (int j = n; j <= width; j++) {
//       // stdout.write('$n $width');

//       for (int k = space; k >= j; k--) {
//         stdout.write(' ');
//       }
//       for (int k = 0; k < j; k++) {
//         stdout.write('$symbol ');
//       }
//       print('');
//     }
//     n += 2;
//     width += 2;
//   }

//   for (int j = 1; j <= height - 1; j++) {
//     for (int k = space - height; k >= 0; k--) {
//       stdout.write(' ');
//     }
//     for (int k = 1; k <= height; k++) {
//       stdout.write('$symbol ');
//     }

//     print('');
//   }
// }
