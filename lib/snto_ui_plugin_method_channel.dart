import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'snto_ui_plugin_platform_interface.dart';

/// An implementation of [SntoUiPluginPlatform] that uses method channels.
class MethodChannelSntoUiPlugin extends SntoUiPluginPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('snto_ui_plugin');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
