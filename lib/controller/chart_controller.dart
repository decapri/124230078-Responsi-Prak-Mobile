import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:responsi_078/models/store_model.dart';

class FavoriteService {
  static Future<List<StoreModel>> getUserChart() async {
    final box = await Hive.openBox('chart');

    String? email = Hive.box('session').get('currentUser');
    if (email == null) return [];

    List list = box.get(email, defaultValue: []) ?? [];

    return list.map((e) => StoreModel.fromJson(jsonDecode(e))).toList();
  }

  static Future<void> toggleChart(StoreModel store) async {
    final box = await Hive.openBox('chart');
    final session = await Hive.openBox('session');

    String? email = session.get('currentUser');
    if (email == null) return;

    List stored = box.get(email, defaultValue: []) ?? [];

    String storeJson = jsonEncode({
      "title": store.title,
      "price": store.price,
      "description": store.description,
      "image": store.image,
    });

    if (stored.contains(storeJson)) {
      stored.remove(storeJson);
    } else {
      stored.add(storeJson);
    }

    box.put(email, stored);
  }

  static Future<bool> isChart(StoreModel store) async {
    final box = await Hive.openBox('chart');
    final session = await Hive.openBox('session');

    String? email = session.get('currentUser');
    if (email == null) return false;

    List stored = box.get(email, defaultValue: []) ?? [];

    String storeJson = jsonEncode({
      "title": store.title,
      "price": store.price,
      "description": store.description,
      "image": store.image,
    });

    return stored.contains(storeJson);
  }
}
