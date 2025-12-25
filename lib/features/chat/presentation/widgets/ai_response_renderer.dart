import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

typedef RetryCallback = void Function();

class AIResponseRenderer extends StatelessWidget {
  final String raw;
  final bool hasError;
  final RetryCallback? onRetry;

  const AIResponseRenderer({
    super.key,
    required this.raw,
    required this.hasError,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    try {
      final decoded = jsonDecode(raw);

      if (decoded is Map && decoded.containsKey('choices')) {
        final message = decoded['choices'][0]?['message']?['content'];
        if (message != null) return _renderWithRetry(message);
      }

      return _renderWithRetry(raw);
    } catch (_) {
      return _renderWithRetry(raw);
    }
  }

  Widget _renderWithRetry(String text) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _renderText(text),
        if (hasError && onRetry != null)
          Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: Center(
              child: ElevatedButton.icon(
                onPressed: onRetry,
                icon: Icon(Icons.refresh, color: Colors.white),
                label: Text("Retry", style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _renderText(String text) {
    final codeRegex = RegExp(r'```(.*?)\n([\s\S]*?)```', multiLine: true);

    final matches = codeRegex.allMatches(text);

    if (matches.isEmpty) return _plainText(text);

    List<Widget> widgets = [];
    int lastIndex = 0;

    for (final match in matches) {
      final beforeCode = text.substring(lastIndex, match.start).trim();
      if (beforeCode.isNotEmpty) widgets.add(_plainText(beforeCode));

      final code = match.group(2) ?? '';
      widgets.add(_codeBlock(code));

      lastIndex = match.end;
    }

    final remaining = text.substring(lastIndex).trim();
    if (remaining.isNotEmpty) widgets.add(_plainText(remaining));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widgets,
    );
  }

  Widget _plainText(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SelectableText(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }

  Widget _codeBlock(String code) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black87,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.grey.shade700),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SelectableText(
                  code,
                  style: const TextStyle(
                    fontFamily: 'Courier',
                    color: Colors.greenAccent,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 4,
              child: IconButton(
                icon: const Icon(Icons.copy, color: Colors.white70, size: 20),
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: code));
                  ScaffoldMessenger.of(
                    navigatorKey.currentContext!,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text('Code copied to clipboard!'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
