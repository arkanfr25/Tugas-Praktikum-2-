import 'dart:io';

void main() {
  // Baca input string
  String? input = stdin.readLineSync();
  if (input == null || input.isEmpty) {
    print(-1);
    return;
  }

  
  int countH = 0;
  int countE = 0;
  int countI = 0;

  for (var ch in input.split('')) {
    if (ch == 'H') {
      countH++;
    } else if (ch == 'E') {
      countE++;
    } else if (ch == 'I') {
      countI++;
    }
  }

  
  if (countH == 0 || countE == 0 || countI == 0) {
    print(-1);
    return;
  }


  int minSet = [countH, countE, countI].reduce((a, b) => a < b ? a : b);


  int panjangCantik = minSet * 3;

  print(panjangCantik);
}
