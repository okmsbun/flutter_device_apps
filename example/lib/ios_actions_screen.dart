import 'package:flutter_device_apps/flutter_device_apps.dart';
import 'package:material_ui/material_ui.dart';

class IosActionsScreen extends StatefulWidget {
  const IosActionsScreen({super.key});

  @override
  State<IosActionsScreen> createState() => _IosActionsScreenState();
}

class _IosActionsScreenState extends State<IosActionsScreen> {
  final _universalLink = TextEditingController(text: 'https://maps.apple.com/?ll=41.0082,28.9784');
  final _nonHttpUrl = TextEditingController(text: 'mailto:demo@example.com');
  final _appStoreId = TextEditingController(text: '915056765');

  String _status = 'Choose an action.';
  bool _opening = false;

  @override
  void dispose() {
    _universalLink.dispose();
    _nonHttpUrl.dispose();
    _appStoreId.dispose();
    super.dispose();
  }

  Future<void> _open(String label, Future<bool> Function() action) async {
    setState(() {
      _opening = true;
      _status = '$label: opening…';
    });

    String status;
    try {
      final opened = await action();
      status = '$label: $opened';
    } catch (error) {
      status = '$label: $error';
    }

    if (!mounted) return;
    setState(() {
      _opening = false;
      _status = status;
    });
  }

  Widget _button(String label, Future<bool> Function() action) {
    return OutlinedButton(
      onPressed: _opening ? null : () => _open(label, action),
      child: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('iOS App Actions')),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Semantics(liveRegion: true, child: Text(_status)),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  TextField(
                    controller: _universalLink,
                    decoration: const InputDecoration(labelText: 'Universal Link'),
                    keyboardType: TextInputType.url,
                  ),
                  _button('Open Universal Link', () {
                    return FlutterDeviceAppsIos.openApp(Uri.parse(_universalLink.text));
                  }),
                  TextField(
                    controller: _nonHttpUrl,
                    decoration: const InputDecoration(labelText: 'Non-HTTP URL'),
                    keyboardType: TextInputType.url,
                  ),
                  _button('Open non-HTTP URL', () {
                    return FlutterDeviceAppsIos.openApp(Uri.parse(_nonHttpUrl.text));
                  }),
                  TextField(
                    controller: _appStoreId,
                    decoration: const InputDecoration(labelText: 'App Store ID'),
                    keyboardType: TextInputType.number,
                  ),
                  _button('Open App Store page', () {
                    return FlutterDeviceAppsIos.openAppStore(appStoreId: _appStoreId.text);
                  }),
                  _button('Write an App Store review', () {
                    return FlutterDeviceAppsIos.openAppStoreReview(appStoreId: _appStoreId.text);
                  }),
                  _button('Open app Settings', FlutterDeviceAppsIos.openAppSettings),
                  _button(
                    'Open notification Settings',
                    FlutterDeviceAppsIos.openNotificationSettings,
                  ),
                  _button(
                    'Open Default Apps Settings',
                    FlutterDeviceAppsIos.openDefaultApplicationsSettings,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
