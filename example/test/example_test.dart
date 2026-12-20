import 'package:example/main.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'lists installed apps through the main package',
    (tester) async {
      final (channelName, identifierField, identifier) = switch (defaultTargetPlatform) {
        TargetPlatform.macOS => (
          'flutter_device_apps_macos/methods',
          'bundleIdentifier',
          'com.example.app',
        ),
        TargetPlatform.linux => (
          'flutter_device_apps_linux/methods',
          'desktopFileId',
          'com.example.app.desktop',
        ),
        _ => ('flutter_device_apps/methods', 'packageName', 'com.example.app'),
      };
      final channel = MethodChannel(channelName);
      final messenger = tester.binding.defaultBinaryMessenger;
      final calls = <String>[];
      messenger.setMockMethodCallHandler(channel, (call) async {
        calls.add(call.method);
        return [
          {'appName': 'Example App', identifierField: identifier},
        ];
      });
      addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

      await tester.pumpWidget(const MainApp());
      await tester.pumpAndSettle();

      expect(find.text('Example App'), findsOneWidget);
      expect(find.text(identifier), findsOneWidget);
      expect(calls, ['listApps']);

      await tester.tap(find.byTooltip('Refresh'));
      await tester.pumpAndSettle();

      expect(find.text('Example App'), findsOneWidget);
      expect(calls, ['listApps', 'listApps']);
    },
    variant: const TargetPlatformVariant({
      TargetPlatform.android,
      TargetPlatform.macOS,
      TargetPlatform.linux,
    }),
  );

  testWidgets('shows iOS opening actions instead of the installed apps screen', (tester) async {
    const channel = MethodChannel('flutter_device_apps_ios/methods');
    final messenger = tester.binding.defaultBinaryMessenger;
    final calls = <MethodCall>[];
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      return call.method != 'openNotificationSettings';
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(const MainApp());
    await tester.pumpAndSettle();

    expect(find.text('iOS App Actions'), findsOneWidget);
    expect(find.text('Installed Apps'), findsNothing);
    expect(calls, isEmpty);

    for (final (label, opened) in [
      ('Open Universal Link', true),
      ('Open non-HTTP URL', true),
      ('Open App Store page', true),
      ('Write an App Store review', true),
      ('Open app Settings', true),
      ('Open notification Settings', false),
      ('Open Default Apps Settings', true),
    ]) {
      final button = find.text(label);
      await tester.scrollUntilVisible(button, 100, scrollable: find.byType(Scrollable).first);
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(find.text('$label: $opened'), findsOneWidget);
    }

    expect(calls.map((call) => (call.method, call.arguments)), [
      ('openApp', 'https://maps.apple.com/?ll=41.0082,28.9784'),
      ('openApp', 'mailto:demo@example.com'),
      ('openAppStore', '915056765'),
      ('openAppStoreReview', '915056765'),
      ('openAppSettings', null),
      ('openNotificationSettings', null),
      ('openDefaultApplicationsSettings', null),
    ]);
  }, variant: const TargetPlatformVariant({TargetPlatform.iOS}));
}
