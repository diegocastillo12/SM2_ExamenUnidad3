import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppVersionLabel extends StatefulWidget {
  const AppVersionLabel({super.key});

  @override
  State<AppVersionLabel> createState() => _AppVersionLabelState();
}

class _AppVersionLabelState extends State<AppVersionLabel> {
  static const _channel = MethodChannel('entrehuellas/app-version');
  late final _metadata = _channel.invokeMapMethod<String, String>('read');

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Map<String, String>?>(
      future: _metadata,
      builder: (context, snapshot) {
        final version = snapshot.data?['version'];
        final build = snapshot.data?['buildNumber'];
        if (version == null || build == null) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Text(
            'Versión $version · Compilación $build',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        );
      },
    );
  }
}
