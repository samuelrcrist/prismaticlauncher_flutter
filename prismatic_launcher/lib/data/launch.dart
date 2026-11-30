import 'dart:io';

import '../data/preferences.dart';


Future<void> launchGame(bool isModded) async {
  final prefs = await readPrefs();
  final gamePath = prefs['gamePath'];

  if(Platform.isWindows) {
    if (isModded) {
      await Process.start(
        '$gamePath\\StardewModdingAPI.exe',
        [],
        workingDirectory: gamePath,
        mode: ProcessStartMode.detached);
    } else {
      await Process.start(
        '$gamePath\\Stardew Valley.exe',
        [],
        workingDirectory: gamePath,
        mode: ProcessStartMode.detached);
    }
  }


}


