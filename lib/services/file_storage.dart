import 'dart:convert';
import 'dart:io';

import 'package:flutter_storage/modeller/my_models.dart';
import 'package:path_provider/path_provider.dart';

class FileStorageService {

  _getFilePath()async{
    var filePath =await getApplicationDocumentsDirectory();
    return filePath.path;
  }

  FileStorageService(){
    _createFile();
  }

  Future<File> _createFile() async{
    var file = File('${_getFilePath()}/info.txt');
    await file.writeAsString('deneme içerik');
    return file;
  }

  void verileriKaydet(UserInformation userInformation) async {
    var file = await _createFile();
    await file.writeAsString(jsonEncode(userInformation));
  }

  Future<UserInformation> verileriOku() async {
    try {
      var file = await _createFile();
      var jsonString = await file.readAsString();
      var jsonMap = jsonDecode(jsonString);
      return UserInformation.fromJson(jsonMap);
    } catch (e) {
      return UserInformation(
        name: '',
        ogrenciMi: false,
        cinsiyet: Cinsiyet.kadin,
        renkler: [],
      );
    } 
  }
}
