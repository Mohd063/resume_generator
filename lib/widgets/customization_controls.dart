import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/theme_provider.dart';

class CustomizationControls extends ConsumerWidget {
  const CustomizationControls({super.key});

  Future<void> _pickColor(
    BuildContext context,
    Color current,
    ValueChanged<Color> onColor,
  ) async {
    Color temp = current;
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Pick color'),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: current,
              onColorChanged: (c) => temp = c,
              enableAlpha: false,
              showLabel: false,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, temp),
              child: const Text('Select'),
            ),
          ],
        );
      },
    );

    onColor(temp);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(themeProvider);
    final notifier = ref.read(themeProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Font Size
        const Text("Font Size",
            style: TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: [
            const Icon(Icons.format_size),
            Expanded(
              child: Slider(
                min: 10,
                max: 36,
                divisions: 26,
                value: theme.fontSize,
                onChanged: (v) => notifier.setFontSize(v),
              ),
            ),
            Text(theme.fontSize.toStringAsFixed(0)),
          ],
        ),
        const SizedBox(height: 16),

        // Font Color
        const Text("Font Color",
            style: TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: [
            const Icon(Icons.color_lens),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () async {
                await _pickColor(
                  context,
                  theme.fontColor,
                  (c) => notifier.setFontColor(c),
                );
              },
              child: Container(
                width: 40,
                height: 24,
                decoration: BoxDecoration(
                  color: theme.fontColor,
                  border: Border.all(color: Colors.black26),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // Background Color
        const Text("Background Color",
            style: TextStyle(fontWeight: FontWeight.bold)),
        Row(
          children: [
            const Icon(Icons.format_color_fill),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () async {
                await _pickColor(
                  context,
                  theme.backgroundColor,
                  (c) => notifier.setBackgroundColor(c),
                );
              },
              child: Container(
                width: 40,
                height: 24,
                decoration: BoxDecoration(
                  color: theme.backgroundColor,
                  border: Border.all(color: Colors.black26),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
