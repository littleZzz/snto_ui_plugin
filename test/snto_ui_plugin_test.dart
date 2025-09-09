import 'package:flutter_test/flutter_test.dart';
import 'package:snto_ui_plugin/snto_ui_plugin.dart';
import 'package:snto_ui_plugin/snto_ui_plugin_platform_interface.dart';
import 'package:snto_ui_plugin/snto_ui_plugin_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockSntoUiPluginPlatform
    with MockPlatformInterfaceMixin
    implements SntoUiPluginPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final SntoUiPluginPlatform initialPlatform = SntoUiPluginPlatform.instance;

  test('$MethodChannelSntoUiPlugin is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelSntoUiPlugin>());
  });

  test('getPlatformVersion', () async {
    SntoUiPlugin sntoUiPlugin = SntoUiPlugin();
    MockSntoUiPluginPlatform fakePlatform = MockSntoUiPluginPlatform();
    SntoUiPluginPlatform.instance = fakePlatform;

    expect(await sntoUiPlugin.getPlatformVersion(), '42');
  });
}
