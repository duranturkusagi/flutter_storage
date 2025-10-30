enum Cinsiyet { erkek, kadin, diger }
enum Renk {sari, kirmizi, mavi,yesil,pembe,mor}
class UserInformation {
  String name;
  bool ogrenciMi;
  Cinsiyet cinsiyet;
  List<Renk> renkler;

  UserInformation({
    required this.name,
    required this.ogrenciMi,
    required this.cinsiyet,
    required this.renkler,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'ogrenciMi': ogrenciMi,
      'cinsiyet': cinsiyet.name,
      'renkler': renkler.map((e) => e.name).toList(),
    };
  }

  UserInformation.fromJson(Map<String, dynamic> json)
      : name = json['name'],
        ogrenciMi = json['ogrenciMi'],
        cinsiyet = Cinsiyet.values
            .firstWhere((e) => e.name == json['cinsiyet']),
        renkler = (json['renkler'] as List)
            .map((e) => Renk.values.firstWhere((r) => r.name == e))
            .toList();
}