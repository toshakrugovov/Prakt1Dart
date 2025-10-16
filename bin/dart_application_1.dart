import 'dart:io';
import 'dart:math';

void main() {
  while (true) {
    print("Выберите режим:");
    print("1 - Игрок против игрока");
    print("2 - Игрок против робота");
    stdout.write("Введите номер: ");
    var mode = stdin.readLineSync();

    playGame(mode == '2');
    stdout.write("Хотите сыграть снова? (д/н): ");
    var again = stdin.readLineSync();
    if (again?.toLowerCase() != 'д') break;
  }
}

void playGame(bool vsBot) {
  int size;
  while (true) {
    stdout.write("Введите размер поля (3-9): ");
    var input = stdin.readLineSync();
    size = int.tryParse(input ?? '') ?? 0;
    if (size >= 3 && size <= 9) break;
    print("Неверный размер, попробуйте снова.");
  }

  List<List<String>> board =
      List.generate(size, (_) => List.generate(size, (_) => '.'));

  var random = Random();
  String currentPlayer = random.nextBool() ? 'X' : 'O';
  print("Первым ходит: $currentPlayer");

  while (true) {
    printBoard(board);

    if (vsBot && currentPlayer == 'O') {
      print("Ход робота (O)...");
      botMove(board, size);
    } else {
      stdout.write("$currentPlayer, введите строку и столбец (например 1 2): ");
      var move = stdin.readLineSync()?.split(' ');
      if (move == null || move.length != 2) {
        print("Неверный ввод. Попробуйте снова.");
        continue;
      }
      int row = int.tryParse(move[0]) ?? 0;
      int col = int.tryParse(move[1]) ?? 0;
      if (row < 1 ||
          row > size ||
          col < 1 ||
          col > size ||
          board[row - 1][col - 1] != '.') {
        print("Неверный ход. Попробуйте снова.");
        continue;
      }
      board[row - 1][col - 1] = currentPlayer;
    }

    if (checkWin(board, currentPlayer)) {
      printBoard(board);
      print("$currentPlayer победил!");
      break;
    }

    if (board.every((row) => row.every((cell) => cell != '.'))) {
      printBoard(board);
      print("Ничья!");
      break;
    }

    currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
  }
}

void printBoard(List<List<String>> board) {
  int size = board.length;
  print("   " + List.generate(size, (i) => i + 1).join(' '));
  for (int i = 0; i < size; i++) {
    print("${i + 1}  " + board[i].join(' '));
  }
}

bool checkWin(List<List<String>> b, String p) {
  int n = b.length;
  for (int i = 0; i < n; i++) {
    if (b[i].every((c) => c == p)) return true;
    if (b.map((row) => row[i]).every((c) => c == p)) return true;
  }
  if (List.generate(n, (i) => b[i][i]).every((c) => c == p)) return true;
  if (List.generate(n, (i) => b[i][n - 1 - i]).every((c) => c == p)) return true;
  return false;
}

void botMove(List<List<String>> board, int size) {
  var random = Random();
  while (true) {
    int r = random.nextInt(size);
    int c = random.nextInt(size);
    if (board[r][c] == '.') {
      board[r][c] = 'O';
      break;
    }
  }
}
