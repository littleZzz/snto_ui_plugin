import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'snto_ui_plugin_method_channel.dart';

abstract class SntoUiPluginPlatform extends PlatformInterface {
  /// Constructs a SntoUiPluginPlatform.
  SntoUiPluginPlatform() : super(token: _token);

  static final Object _token = Object();

  static SntoUiPluginPlatform _instance = MethodChannelSntoUiPlugin();

  /// The default instance of [SntoUiPluginPlatform] to use.
  ///
  /// Defaults to [MethodChannelSntoUiPlugin].
  static SntoUiPluginPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [SntoUiPluginPlatform] when
  /// they register themselves.
  static set instance(SntoUiPluginPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
