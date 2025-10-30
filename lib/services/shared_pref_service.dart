// ignore_for_file: unrelated_type_equality_checks

import 'package:flutter_storage/modeller/my_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceService {
  void verileriKaydet(UserInformation userInformation) async {
    final preferences = await SharedPreferences.getInstance();

    preferences.setString("isim", userInformation.name);
    preferences.setBool("ogrenciMi", userInformation.ogrenciMi);
    preferences.setInt("cinsiyet", userInformation.cinsiyet.index);
    preferences.setStringList(
      "renkler",
      userInformation.renkler.map((e) => e.name).toList(),
    );
  }

  Future<UserInformation> verileriOku() async {
    final preferences = await SharedPreferences.getInstance();
    final name = preferences.getString("isim") ?? "";
    final ogrenciMi = preferences.getBool("ogrenciMi") ?? false;
    final cinsiyetIndex = preferences.getInt("cinsiyet") ?? 0;
    final List<Renk> renkler = preferences.getStringList("renkler") == null
        ? []
        : (preferences.getStringList("renkler") as List)
              .map((e) => Renk.values.firstWhere((r) => r.name == e))
              .toList();

    return UserInformation(
      name: name,
      ogrenciMi: ogrenciMi,
      cinsiyet: Cinsiyet.values[cinsiyetIndex],
      renkler: renkler,
    );
  }
}
