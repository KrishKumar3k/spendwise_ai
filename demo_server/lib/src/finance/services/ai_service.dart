import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../generated/protocol.dart';

class AiService {
  AiService({
    required this.apiKey,
    this.model = 'gemini-2.5-flash',
    this.onLog,
  });

  final String? apiKey;
  final String model;
  final void Function(String message)? onLog;

  bool get isConfigured => apiKey != null && apiKey!.trim().isNotEmpty;

  Future<String?> generateText(
    String prompt, {
    String? systemInstruction,
    int maxOutputTokens = 900,
    double temperature = 0.4,
  }) async {
    if (!isConfigured) return null;
    final parts = <Map<String, dynamic>>[
      {'text': prompt},
    ];
    final body = <String, dynamic>{
      'contents': [
        {
          'role': 'user',
          'parts': parts,
        },
      ],
      'generationConfig': {
        'temperature': temperature,
        'maxOutputTokens': maxOutputTokens,
        'thinkingConfig': {'thinkingBudget': 0},
      },
      if (systemInstruction != null)
        'systemInstruction': {
          'parts': [
            {'text': systemInstruction},
          ],
        },
    };
    final text = await _call(body);
    return text?.trim();
  }

  Future<ReceiptScanResult?> scanReceipt({
    required String base64Image,
    required String mimeType,
    required List<String> categories,
  }) async {
    if (!isConfigured) return null;
    final prompt =
        '''
You extract receipt data for a student budgeting app. Return ONLY valid JSON with keys:
merchant (string or null), totalMinor (integer in the smallest currency unit, e.g. paise),
category (one of: ${categories.join(', ')}), occurredAt (ISO-8601 string or null),
items (array of short item names), confidence (0-100 integer), rawText (short summary).

Rules:
- Read the final total, not subtotals.
- If the currency is INR, convert rupees to paise by multiplying by 100.
- Never invent a merchant or amount that is not visible.
- If uncertain, use null and lower confidence.
''';
    final body = <String, dynamic>{
      'contents': [
        {
          'role': 'user',
          'parts': [
            {'text': prompt},
            {
              'inlineData': {
                'mimeType': mimeType,
                'data': base64Image,
              },
            },
          ],
        },
      ],
      'generationConfig': {
        'temperature': 0.1,
        'maxOutputTokens': 1024,
        'responseMimeType': 'application/json',
        'thinkingConfig': {'thinkingBudget': 0},
      },
    };
    final text = await _call(body);
    if (text == null) return null;
    final json = _extractJson(text);
    if (json == null) {
      onLog?.call(
        'Gemini scanReceipt returned non-JSON text (${text.length} chars)',
      );
      return null;
    }
    final rawTotal = json['totalMinor'] ?? json['total'] ?? json['amount'];
    int? amountMinor;
    if (rawTotal is int) {
      amountMinor = rawTotal;
    } else if (rawTotal is double) {
      amountMinor = (rawTotal * 100).round();
    } else if (rawTotal != null) {
      final cleaned = rawTotal.toString().replaceAll(RegExp(r'[^0-9.-]'), '');
      if (cleaned.contains('.')) {
        final d = double.tryParse(cleaned);
        if (d != null) amountMinor = (d * 100).round();
      } else {
        amountMinor = int.tryParse(cleaned);
      }
    }
    final confidence = json['confidence'];
    final items = (json['items'] as List?)?.whereType<String>().toList() ?? [];
    final occurredAt = DateTime.tryParse('${json['occurredAt'] ?? ''}');
    return ReceiptScanResult(
      merchant: _clean(json['merchant']),
      amountMinor: amountMinor,
      categoryName: _clean(json['category']),
      occurredAt: occurredAt?.toUtc(),
      items: items.take(8).toList(),
      confidence: confidence is num
          ? confidence.round().clamp(0, 100)
          : int.tryParse('${confidence ?? ''}')?.clamp(0, 100) ?? 0,
      rawText: _clean(json['rawText']),
    );
  }

  Future<String?> _call(Map<String, dynamic> body) async {
    final uri = Uri.https(
      'generativelanguage.googleapis.com',
      '/v1beta/models/$model:generateContent',
      {'key': apiKey},
    );
    try {
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 30));
      if (response.statusCode < 200 || response.statusCode >= 300) {
        onLog?.call(
          'Gemini HTTP ${response.statusCode}: ${response.body.length > 300 ? response.body.substring(0, 300) : response.body}',
        );
        return null;
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! Map) return null;
      final candidates = decoded['candidates'];
      if (candidates is! List || candidates.isEmpty) {
        onLog?.call('Gemini returned no candidates');
        return null;
      }
      final content = (candidates.first as Map)['content'];
      if (content is! Map) return null;
      final parts = content['parts'];
      if (parts is! List) return null;
      final buffer = StringBuffer();
      for (final part in parts) {
        if (part is Map && part['thought'] != true && part['text'] is String) {
          buffer.write(part['text']);
        }
      }
      final value = buffer.toString().trim();
      return value.isEmpty ? null : value;
    } catch (e) {
      onLog?.call('Gemini request error: $e');
      return null;
    }
  }

  Map<String, dynamic>? _extractJson(String value) {
    final cleaned = value
        .replaceAll(RegExp(r'^```(?:json)?', multiLine: true), '')
        .replaceAll(RegExp(r'```$'), '')
        .trim();
    try {
      final decoded = jsonDecode(cleaned);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (_) {
      final start = cleaned.indexOf('{');
      final end = cleaned.lastIndexOf('}');
      if (start < 0 || end <= start) return null;
      try {
        final decoded = jsonDecode(cleaned.substring(start, end + 1));
        return decoded is Map<String, dynamic> ? decoded : null;
      } catch (_) {
        return null;
      }
    }
  }

  String? _clean(Object? value) {
    if (value == null) return null;
    final text = value.toString().trim();
    if (text.isEmpty || text.toLowerCase() == 'null') return null;
    return text;
  }
}
