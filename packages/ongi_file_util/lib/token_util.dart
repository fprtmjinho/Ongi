import 'package:ongi_platform_util/platform.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

const FlutterSecureStorage secureStorage = FlutterSecureStorage();

Future<void> writeTokens(String tokenJson) async {
  if (Platform.isMobile()) {
    await secureStorage.write(key: 'token_data', value: tokenJson);
  } else {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('token_data', tokenJson);
  }
}

Future<String?> getTokens() async {
  if (Platform.isMobile()) {
    return await secureStorage.read(key: 'token_data');
  } else {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('token_data');
  }
}

Future<void> deleteTokens() async {
  if (Platform.isMobile()) {
    await secureStorage.delete(key: 'token_data');
  } else {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove('token_data');
  }
}
