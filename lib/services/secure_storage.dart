// ignore_for_file: unrelated_type_equality_checks

import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_storage/modeller/my_models.dart';

class SecureStorageService {
  late final FlutterSecureStorage preferences;
  void verileriKaydet(UserInformation userInformation) async {
    preferences = FlutterSecureStorage();

    await preferences.write(key: "isim", value: userInformation.name);
    await preferences.write(
      key: "ogrenciMi",
      value: userInformation.ogrenciMi.toString(),
    );
    await preferences.write(
      key: "cinsiyet",
      value: userInformation.cinsiyet.index.toString(),
    );
    await preferences.write(
      key: "renkler",
      value: jsonEncode(userInformation.renkler.map((e) => e.name).toList()),
    );
  }

  Future<UserInformation> verileriOku() async {
    preferences = FlutterSecureStorage();
    final name = await preferences.read(key: "isim") ?? "";
    final ogrenciMi = await preferences.read(key: "ogrenciMi") ?? "false";
    var cinsiyetIndex = await preferences.read(key: "cinsiyet") ?? '0';
    final List<Renk> renkler = await preferences.read(key: "renkler") == null
        ? []
        : (await preferences.read(key: "renkler") as List)
              .map((e) => Renk.values.firstWhere((r) => r.name == e))
              .toList();

    return UserInformation(
      name: name,
      ogrenciMi: bool.parse(ogrenciMi),
      cinsiyet: Cinsiyet.values[int.parse(cinsiyetIndex)],
      renkler: renkler
          .map((e) => Renk.values.firstWhere((r) => r.name == e))
          .toList(),
    );
  }
}
