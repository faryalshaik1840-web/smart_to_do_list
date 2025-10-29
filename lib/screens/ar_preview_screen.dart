import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class ARPreviewScreen extends StatelessWidget {
  const ARPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    String? modelUrl;
    String? title;
    if (args is Map) {
      modelUrl = args['modelUrl'] as String?;
      title = args['title'] as String?;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title ?? 'AR Preview'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (kIsWeb) ...[
                const Icon(Icons.warning_amber_rounded, size: 64, color: Colors.orange),
                const SizedBox(height: 12),
                const Text('AR is not supported on web in this app.', textAlign: TextAlign.center),
                const SizedBox(height: 8),
                const Text('A 2D preview or model URL will be shown instead.'),
                const SizedBox(height: 20),
              ] else ...[
                // For native platforms we currently show a placeholder. If you
                // add `ar_flutter_plugin` we can replace this with a real AR view.
                const Icon(Icons.view_in_ar, size: 64, color: Colors.blueAccent),
                const SizedBox(height: 12),
                const Text('AR preview (native only).'),
                const SizedBox(height: 20),
              ],

              if (modelUrl != null) ...[
                Text('Model: $modelUrl', textAlign: TextAlign.center),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () {
                    // On devices with AR plugin installed we'd launch the AR view.
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('AR open requested (not implemented)')),
                    );
                  },
                  child: const Text('Open in AR'),
                ),
              ] else ...[
                const Text('No model URL provided. Use the detail screen to pass a model URL.'),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
