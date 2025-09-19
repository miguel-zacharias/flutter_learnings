import 'package:flutter/material.dart';

class UserProfileModel extends ChangeNotifier {
  String _name = 'Miguel';
 int _age = 18;
 String _email = 'miguel.odin11@gmail.com';
 bool _isOnline = false;
 List<String> _hobbies = ['Tocar Bateria', 'Programar', 'Produzir Músicas'];


 String get name => _name;
 String get email => _email;
 int get age => _age;
 bool get isOnline => _isOnline;
 List<String> get hobbies => List.unmodifiable(_hobbies);

 void updateName(String newName) {
   _name = newName;
   notifyListeners();
 }

 void updateEmail(String newEmail) {
   _email = newEmail;
   notifyListeners();
 }

 void updateAge(int newAge) {
   _age = newAge;
   notifyListeners();
 }

 void toggleOnlineStatus() {
   _isOnline = !_isOnline;
   notifyListeners();
 }

 void addHobby(String hobby) {
  if(!_hobbies.contains(hobby)) {
   _hobbies.add(hobby);
   notifyListeners();
  }
 }

 void removeHobby(String hobby) {
   _hobbies.remove(hobby);
   notifyListeners();
 }

 void reset() {
   _name = 'Miguel';
   _age = 18;
   _email = 'miguel.odin11@gmail.com';
   _isOnline = false;
   _hobbies = ['Tocar Bateria', 'Programar', 'Produzir Músicas'];
   notifyListeners();
 }
}