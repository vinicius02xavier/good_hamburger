import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/menu_item.dart';

class MenuService {
  Future<List<MenuItem>> loadMenu() async {
    await Future.delayed(Duration(seconds: 1)); // Simulate network delay
    final data = await rootBundle.loadString('assets/menu.json');
    final Map<String, dynamic> jsonMap = json.decode(data);

    final sandwiches = (jsonMap['sandwiches'] as List)
        .map((e) => MenuItem.fromJson(e as Map<String, dynamic>));
    final extras = (jsonMap['extras'] as List)
        .map((e) => MenuItem.fromJson(e as Map<String, dynamic>));
    
    return [...sandwiches, ...extras];
  }
}