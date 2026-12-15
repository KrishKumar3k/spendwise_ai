import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

/// Sends auth verification codes via Resend when configured, and falls back
/// to server logs in local development when no API key is present.
Future<void> sendVerificationEmail(
  Session session, {
  required String toEmail,
  required String subject,
  required String headline,
  required String code,
  required String purpose,
}) async {
  final apiKey =
      Platform.environment['RESEND_API_KEY'] ??
      session.serverpod.getPassword('resendApiKey');
  final fromAddress =
      Platform.environment['EMAIL_FROM'] ??
      session.serverpod.getPassword('emailFrom') ??
      'SpendWise AI <onboarding@resend.dev>';

  if (apiKey == null || apiKey.trim().isEmpty) {
    session.log(
      '$purpose code for $toEmail: <$code>',
      level: LogLevel.info,
    );
    return;
  }

  final response = await http
      .post(
        Uri.https('api.resend.com', '/emails'),
        headers: {
          'Authorization': 'Bearer ${apiKey.trim()}',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'from': fromAddress,
          'to': [toEmail],
          'subject': subject,
          'text':
              '$headline\n\nYour verification code is: $code\n\nIf you did not request this, you can safely ignore this email.',
          'html':
              '<div style="font-family:sans-serif;max-width:480px;margin:auto;padding:24px;border:1px solid #e5e0d5;border-radius:16px">'
              '<h2 style="margin-top:0;color:#191712">SpendWise AI</h2>'
              '<p style="color:#5e584d">$headline</p>'
              '<div style="font-size:28px;font-weight:700;letter-spacing:6px;padding:16px;background:#f3efe5;border-radius:12px;text-align:center;color:#191712">$code</div>'
              '<p style="color:#5e584d;font-size:12px;margin-top:16px">If you did not request this, you can safely ignore this email.</p>'
              '</div>',
        }),
      )
      .timeout(const Duration(seconds: 15));

  if (response.statusCode < 200 || response.statusCode >= 300) {
    session.log(
      'Failed to send $purpose email to $toEmail (status ${response.statusCode})',
      level: LogLevel.warning,
    );
  }
}
