import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:uuid/uuid.dart';

class DeviceFingerprintHelper {
  static final Uuid uuidGen = Uuid();
  static final FlutterSecureStorage storage = FlutterSecureStorage();
  static final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

  static Future<String> _getOrCreateUUID() async {
    String? uuid = await storage.read(key: "device_uuid");
    if (uuid == null) {
      uuid = uuidGen.v4();
      await storage.write(key: "device_uuid", value: uuid);
    }
    return uuid;
  }

  static Future<String> getDeviceFingerprint() async {
    final uuid = await _getOrCreateUUID();
    String model = "";
    String platformId = "";

    if (Platform.isAndroid) {
      final android = await deviceInfo.androidInfo;
      platformId = android.id;
      model = "${android.manufacturer} ${android.model}";
    } else if (Platform.isIOS) {
      final ios = await deviceInfo.iosInfo;
      platformId = ios.identifierForVendor ?? "";
      model = ios.utsname.machine;
    }
    String fingerprintData = "$uuid|$platformId";
    List<int> bytes = utf8.encode(fingerprintData);
    Digest hash = sha256.convert(bytes);

    return "$model: $hash";
  }
}
