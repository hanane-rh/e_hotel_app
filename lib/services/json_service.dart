import 'dart:convert';//// pour encoder/décoder JSON
import 'package:flutter/services.dart';//// pour lire les assets (fichiers JSON)
import 'package:shared_preferences/shared_preferences.dart';//// pour sauvegarde locale simple
import '../models/hotel.dart';
import '../models/user.dart';

class JsonService {
  static const String _usersKey = 'users_data';

  static Future<List<User>> loadUsers() async {
    try {
      final prefs = await SharedPreferences.getInstance();//lire et écrire des données persistantes
      final stored = prefs.getString(_usersKey);//clé sous laquelle on a stocké la liste des utilisateurs.

      if (stored != null) {
        final jsonList = json.decode(stored) as List<dynamic>;
        return jsonList.map((j) => User.fromJson(j)).toList();
      } else {
        final data = await rootBundle.loadString('assets/users.json');//rootBundle pour accéder aux fichiers dans le dossier assets
        final jsonList = json.decode(data) as List<dynamic>;
        return jsonList.map((j) => User.fromJson(j)).toList();
      }
    } catch (e) {
      print('Error loading users: $e');
      return [];
    }
  }

  static Future<void> saveUsers(List<User> users) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final jsonList = users.map((u) => u.toJson()).toList();
      await prefs.setString(_usersKey, json.encode(jsonList));
    } catch (e) {
      print('Error saving users: $e');
    }
  }

  static Future<void> addUser(User user) async {
    final users = await loadUsers();
    users.add(user);
    await saveUsers(users);
  }

  static Future<List<Hotel>> loadHotels() async {
    final data = await rootBundle.loadString('assets/hotels.json');
    final List jsonResult = json.decode(data);
    return jsonResult.map((e) => Hotel.fromJson(e)).toList();
  }
}