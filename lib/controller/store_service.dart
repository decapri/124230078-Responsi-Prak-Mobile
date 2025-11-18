import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:responsi_078/models/store_model.dart';

class StoreService {
  Future<List<StoreModel>> fetchStoreData() async {
    final response = await http.get(
      Uri.parse("https://fakestoreapi.com/products"),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      List<dynamic> list = jsonData['data'];

      return list.map((item) => StoreModel.fromJson(item)).toList();
    } else {
      throw Exception("Gagal mengambil data store");
    }
  }
}
