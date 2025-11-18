import 'package:hive/hive.dart';

part 'user.g.dart';

@HiveType(typeId: 0)
class User extends HiveObject {
  @HiveField(0)
  String username;

  @HiveField(1)
  String password;

  @HiveField(2)
  String? foto; // path foto profil

  @HiveField(3)
  List<String> favorites; // list favorite

  User({
    required this.username,
    required this.password,
    this.foto,
    List<String>? favorites,
  }) : favorites = favorites ?? [];
}
