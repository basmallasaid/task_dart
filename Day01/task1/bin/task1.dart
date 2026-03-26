import 'dart:io';

void main() {
  print("Please Enter Your First Name:");
  String firstName = stdin.readLineSync().toString();

  print("Please Enter Your Last Name:");
  String lastName = stdin.readLineSync().toString();

  print("Please Enter Your Birth Year:");
  String birthYear = stdin.readLineSync().toString();

  var birthYearInt = int.tryParse(birthYear);
  if (birthYearInt == null) {
    print("Invalid birth year!");
    return;
  }
  int age = 2026 - birthYearInt;
  assert(age > 0, "Age has to be greater than 0");

  firstName = firstName.trim();
  lastName = lastName.trim();

  String cleanFirstName =
      firstName.replaceAll(RegExp("[^a-zA-Z]"), "");
  String cleanLastName =
      lastName.replaceAll(RegExp("[^a-zA-Z]"), "");

  String firstPart = cleanFirstName.length >= 2
      ? cleanFirstName.substring(0, 2).toUpperCase() : cleanFirstName.toUpperCase();

  String lastPart = cleanLastName.length >= 2
      ? cleanLastName.substring(0, 2).toLowerCase(): cleanLastName.toLowerCase();

  String lastTwoDigits = birthYear.length >= 2
      ? birthYear.substring(birthYear.length - 2): birthYear;

  String userName = firstPart + lastPart + lastTwoDigits;

  if (userName.compareTo("admin123") == 0) {
    print("Username is not allowed!");
  }

  String userClassification;
  String accessLevel;
  if (age >= 18) {
    userClassification = "Adult";
    accessLevel = "Full";
  } else {
    userClassification = "Minor";
    accessLevel = "Limited";
  }
  bool exit = false;

  while (!exit) {
    print("\n----------------------");
    print("1- Show User Info");
    print("2- Check age category");
    print("3- Show Username");
    print("4- Exit");
    print("----------------------");
    print("Please choose a number:");

    String choice = stdin.readLineSync().toString();
    switch (choice) {
      case '1':
        print("\nEntered Data:");
        print("First Name: $firstName");
        print("Last Name: $lastName");
        print("Birth Year: $birthYear");
        print("\nCleaned Data:");
        print("First Name: $cleanFirstName");
        print("Last Name: $cleanLastName");
        break;

      case '2':
        print("\nAge: $age");
        print("Classification: $userClassification");
        print("Access Level: $accessLevel");
        break;

      case '3':
        print("\nGenerated Username: $userName");
        break;

      case '4':
        print("Exiting program...");
        exit = true;
        break;

      default:
        print("Invalid choice, try again.");
    }
  }
}