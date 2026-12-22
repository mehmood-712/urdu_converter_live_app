import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../domain/conversion_mode.dart';
import '../domain/urdu_conversion_service.dart';

class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController _inputController = TextEditingController();

  final TextEditingController _outputController = TextEditingController();

  final UrduConversionService _conversionService = UrduConversionService();

  Timer? _debounce;
  ConversionMode _mode = ConversionMode.auto;

  void _onInputChanged(String value) {
    _debounce?.cancel();

    _debounce = Timer(const Duration(milliseconds: 180), () {
      if (!mounted) return;

      final converted = _conversionService.convert(
        value,
        mode: _mode,
      );

      setState(() {
        _outputController.value = TextEditingValue(
          text: converted,
          selection: TextSelection.collapsed(
            offset: converted.length,
          ),
        );
      });
    });
  }

  void _changeMode(ConversionMode? mode) {
    if (mode == null) return;

    setState(() => _mode = mode);
    _onInputChanged(_inputController.text);
  }

  Future<void> _copyOutput() async {
    await Clipboard.setData(
      ClipboardData(text: _outputController.text),
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Urdu text copied to clipboard'),
      ),
    );
  }

  void _clearAll() {
    _debounce?.cancel();
    _inputController.clear();
    _outputController.clear();
    setState(() {});
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 760;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.translate_rounded),
            SizedBox(width: 10),
            Text('Live Urdu'),
          ],
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 8),
                Text(
                  'Write naturally. Read in Urdu.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF173D32),
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Live Roman Urdu conversion as you type',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: Colors.black54),
                ),
                const SizedBox(height: 22),
                Wrap(
                  alignment: WrapAlignment.center,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    const Text('Conversion mode'),
                    DropdownButton<ConversionMode>(
                      value: _mode,
                      borderRadius: BorderRadius.circular(12),
                      items: ConversionMode.values
                          .map(
                            (mode) => DropdownMenuItem(
                              value: mode,
                              child: Text(mode.label),
                            ),
                          )
                          .toList(),
                      onChanged: _changeMode,
                    ),
                    TextButton.icon(
                      onPressed: _clearAll,
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('Clear'),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: isWide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: _inputPanel()),
                            const SizedBox(width: 18),
                            Expanded(child: _outputPanel()),
                          ],
                        )
                      : Column(
                          children: [
                            Expanded(child: _inputPanel()),
                            const SizedBox(height: 14),
                            Expanded(child: _outputPanel()),
                          ],
                        ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Offline starter engine: Roman Urdu transliteration and a limited set of English phrase translations.',
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: Colors.black54),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputPanel() {
    return _panel(
      title: 'YOUR TEXT',
      trailing: const Icon(
        Icons.edit_outlined,
        size: 19,
      ),
      child: TextField(
        controller: _inputController,
        onChanged: _onInputChanged,
        expands: true,
        maxLines: null,
        minLines: null,
        textAlignVertical: TextAlignVertical.top,
        keyboardType: TextInputType.multiline,
        decoration: const InputDecoration(
          hintText: 'Type here… e.g. Assalam o alaikum, aap kesay hain?',
          contentPadding: EdgeInsets.all(18),
        ),
      ),
    );
  }

  Widget _outputPanel() {
    return _panel(
      title: 'URDU OUTPUT',
      trailing: IconButton(
        tooltip: 'Copy Urdu text',
        onPressed: _outputController.text.isEmpty ? null : _copyOutput,
        icon: const Icon(
          Icons.copy_rounded,
          size: 19,
        ),
      ),
      child: TextField(
        controller: _outputController,
        expands: true,
        maxLines: null,
        minLines: null,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
        textAlignVertical: TextAlignVertical.top,
        keyboardType: TextInputType.multiline,
        style: const TextStyle(
          fontSize: 23,
          height: 1.8,
        ),
        decoration: const InputDecoration(
          hintText: 'اردو متن یہاں ظاہر ہوگا',
          contentPadding: EdgeInsets.all(18),
        ),
      ),
    );
  }

  Widget _panel({
    required String title,
    required Widget trailing,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFE2E9E5),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x09000000),
            blurRadius: 22,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF537065),
                ),
              ),
              const Spacer(),
              trailing,
            ],
          ),
          const SizedBox(height: 8),
          Expanded(child: child),
        ],
      ),
    );
  }
}
