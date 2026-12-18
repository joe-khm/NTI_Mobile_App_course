import 'dart:io';

String input(String message) {
  print(message);
  return stdin.readLineSync() ?? '';
}

void bookNewSeat(List<List<String>> seats, Map<String, String> users) {
  String rowInput = input("Enter row (1-5) or 'exit':");

  if (rowInput == 'exit') return;

  int row = int.tryParse(rowInput) ?? 0;
  int col = int.tryParse(input('Enter column (1-5):')) ?? 0;

  if (row < 1 || row > 5 || col < 1 || col > 5) {
    print('Invalid seat!');
    return;
  }

  if (seats[row - 1][col - 1] == 'B') {
    print('Seat already booked!');
    return;
  }

  String name = input('Enter your name:');
  String phone = input('Enter your phone:');

  seats[row - 1][col - 1] = 'B';

  users['$row,$col'] = '$name - $phone';

  print('Seat booked successfully!');
}

void showSeats(List<List<String>> seats) {
  print('\nTheater Seats:');

  for (int i = 0; i < seats.length; i++) {
    print(seats[i].join(' '));
  }
}

void showUsersData(Map<String, String> users) {
  print('\nUsers Booking Details:');

  users.forEach((seat, user) {
    print('Seat $seat: $user');
  });
}

void main() {
  List<List<String>> seats = [
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
    ['E', 'E', 'E', 'E', 'E'],
  ];

  Map<String, String> users = {};

  while (true) {
    print('\nWelcome To Our Theater');
    print('1. Book new seat');
    print('2. Show theater seats');
    print('3. Show users data');
    print('4. Exit');

    String choice = input('Choose:');

    if (choice == '1') {
      bookNewSeat(seats, users);
    } else if (choice == '2') {
      showSeats(seats);
    } else if (choice == '3') {
      showUsersData(users);
    } else if (choice == '4') {
      print('Goodbye!');
      break;
    } else {
      print('Invalid choice!');
    }
  }
}
