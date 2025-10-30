import 'package:flutter/material.dart';
import 'package:flutter_storage/modeller/my_models.dart';
import 'package:flutter_storage/services/shared_pref_service.dart';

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
  var preferenceService = SharedPreferenceService();

  @override
  void initState() {
    super.initState();
    verileriOku();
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
          for (var renk in Renk.values) _buildCheckboxListTiles(renk),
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
          TextButton(
            onPressed: () {
              var userInformation = UserInformation(
                name: nameController.text,
                ogrenciMi: ogrenciMi,
                cinsiyet: secilenCinsiyet,
                renkler: secilenRenkler,
              );
              preferenceService.verileriKaydet(userInformation);
            },
            child: const Text("Kaydet"),
          ),
        ],
      ),
    );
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
  
  void verileriOku() async{
    var userInformation = await preferenceService.verileriOku();
    setState(() {
      nameController.text = userInformation.name;
      ogrenciMi = userInformation.ogrenciMi;
      secilenCinsiyet = userInformation.cinsiyet;
      secilenRenkler = userInformation.renkler;
    });
  }
}
