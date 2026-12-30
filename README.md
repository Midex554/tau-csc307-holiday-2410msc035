# TAU-CSC 307 Holiday Assignment

Name: Olorunshola Olamide Isaiah
Matric no: 24/10MSC035
Flutter version: 3.50.1 (stable), Dart 3.14.0

This is my submission for the holiday practical. It has four Flutter apps, one folder each. I built them in Android Studio and committed as I went, so the commit history follows how each app came together.

## App 1: Profile Card (app1_profile_card)

This is a digital ID card for a student. It shows my avatar, name, matric number, department, level, a short bio and my contact details. There is a switch in the top bar that changes between light and dark mode. On a wide window the card and the details sit side by side, and on a phone they stack.

Light mode  Dark mode 

 ![App 1 light](app1_profile_card/screenshots/app1_light.png)  
![App 1 dark](app1_profile_card/screenshots/app1_dark.png) 

## App 2: Unit Converter and CGPA Calculator (app2_unit_converter)

It has two tabs. The first converts length, weight and temperature, and you can swap the two units with one button. The second is a CGPA calculator where you add courses with a code, the units and a grade. You can remove a course, and it shows an error if the code is empty or the units are not between 1 and 6. I also wrote a few unit tests for the conversion and CGPA logic.

 Unit Converter & CGPA Calculator 
![App 2 converter](app2_unit_converter/screenshots/app2_converter.png) 
![App 2 CGPA](app2_unit_converter/screenshots/app2_cgpa.png)  
![App 2 tests](app2_unit_converter/screenshots/app2_tests.png) |

## App 3: Expense Tracker (app3_expense_tracker)

The home screen shows total income, total expense and the balance. The Add button opens a second screen where I enter a title, amount, category and a date from the date picker. The list can be filtered by income or expense and by category. Swiping a transaction to the left deletes it, and the snackbar at the bottom has an Undo button to bring it back.

 Home  Add transaction 
 ![App 3 home](app3_expense_tracker/screenshots/app3_home.png) 
 ![App 3 add](app3_expense_tracker/screenshots/app3_add.png) |

## App 4: Notes and Tasks (app4_notes_app)

I can create, edit and delete notes. A note can also be marked as a task, which gives it a tick box. The search bar filters the list while I type, and there are chips to show only notes or only tasks. Everything is saved with shared_preferences, so the data is still there after closing and reopening the app.

 List | Search 
  ![App 4 list](app4_notes_app/screenshots/app4_list.png) 
  ![App 4 search](app4_notes_app/screenshots/app4_search.png)

## Running an app

Open one of the app folders in a terminal, then run `flutter pub get` and `flutter run`.