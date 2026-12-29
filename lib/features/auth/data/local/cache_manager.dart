import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class CacheManger{
  static final storage = FlutterSecureStorage();
  static Future<void>saveToken(String token){
    return storage.write(key: "token", value: token);
  }


  static Future<String?>getToken(){
   return storage.read(key: "token");
  }

 static Future<void> deleteToken(){
    return storage.delete(key: "token");
  }
}