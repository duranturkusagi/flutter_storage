import 'package:flutter/material.dart';
import 'package:flutter_storage/modeller/my_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferenceKullanimi extends StatefulWidget {
  const SharedPreferenceKullanimi({super.key});

  @override
  State<SharedPreferenceKullanimi> createState() =>
      _SharedPreferenceKullanimiState();
}

class _SharedPreferenceKullanimiState extends State<SharedPreferenceKullanimi> {
  Cinsiyet secilenCinsiyet = Cinsiyet.kadin;
  List<Renk> secilenRenkler = [];
  var ogrenciMi = false;
  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _verileriOku();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared Preference Kullanımı')),
      body: ListView(
        children: [
          ListTile(
            title: TextField(
              controller: nameController,
              decoration: InputDecoration(labelText: "Adınızı Giriniz"),
            ),
          ),
          for (var cinsiyet in Cinsiyet.values)
          _buildRadioListTiles(cinsiyet, cinsiyet.name),
          const Divider(),
          for (var renk in Renk.values)
            _buildCheckboxListTiles(renk),
          const Divider(),
          SwitchListTile(
            title: const Text("Öğrenci misiniz?"),
            value: ogrenciMi,
            onChanged: (bool value) {
              setState(() {
                ogrenciMi = value;
              });
            },
          ),
          TextButton(onPressed: _verileriKaydet, child: const Text("Kaydet")),
        ],
      ),
    );
  }

  void _verileriKaydet() async{
    final name = nameController.text;
    final preferences = await SharedPreferences.getInstance();

    preferences.setString("isim", name);
    preferences.setBool("ogrenciMi", ogrenciMi);
    preferences.setInt("cinsiyet", secilenCinsiyet.index);
    preferences.setStringList("renkler", secilenRenkler.map((e) => e.name).toList());
  }

  void _verileriOku() async {
    final preferences = await SharedPreferences.getInstance();
    final name = preferences.getString("isim") ?? "";
    final ogrenciMi = preferences.getBool("ogrenciMi") ?? false;
    final cinsiyetIndex = preferences.getInt("cinsiyet") ?? 0;
    final renkler = preferences.getStringList("renkler") ?? <String>[];

    setState(() {
      nameController.text = name;
      this.ogrenciMi = ogrenciMi;
      secilenCinsiyet = Cinsiyet.values[cinsiyetIndex];
      secilenRenkler = renkler.map((e) => Renk.values.firstWhere((r) => r.name == e)).toList();
    });
  }

  Widget _buildCheckboxListTiles(Renk renk) {
    return CheckboxListTile(
      title: Text(renk.name),
      value: secilenRenkler.contains(renk),
      onChanged: (bool? value) {
        setState(() {
          if (value == true) {
            secilenRenkler.add(renk);
          } else {
            secilenRenkler.remove(renk);
          }
        });
      },
    );
  }

  Widget _buildRadioListTiles(Cinsiyet cinsiyet, String title) {
    return RadioListTile(
      title: Text(title),
      value: cinsiyet,
      groupValue: secilenCinsiyet,
      onChanged: (Cinsiyet? value) {
        setState(() {
          secilenCinsiyet = value!;
        });
      },
    );
  }
}
