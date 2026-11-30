import 'dart:convert';
import 'dart:io';

Future<void> initPrefs() async {
  String? platformPath;
  platformPath = setPlatformPath();

  Map<String, dynamic> prefs = {
    'gamePath' : platformPath,
  };
  String jsonString = jsonEncode(prefs);
  final file = File('preferences.json');
  await file.writeAsString(jsonString);
  print('Preferences saved to: ${file.absolute.path}');
}


String setPlatformPath() {
  final String? home = Platform.environment['HOME'];
  String path;
  if (Platform.isWindows) {
    path = r"C:\Program Files (x86)\Steam\steamapps\common\Stardew Valley";
    return path;
  }
  if(Platform.isMacOS) {
    path = "$home/Library/Application Support/Steam/steamapps/common/Stardew Valley/Contents/MacOS";
    return path;
  }
  if(Platform.isLinux) {
    path = "$home/.local/share/Steam/steamapps/common/Stardew Valley";
  }
  
  return "Not found";

}

Future<Map<String, dynamic>> readPrefs() async {
  final file = File("preferences.json");
  final prefs = await file.readAsString();
  return jsonDecode(prefs) as Map<String, dynamic>;
}