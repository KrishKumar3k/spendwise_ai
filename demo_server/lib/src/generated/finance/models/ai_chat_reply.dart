/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:demo_server/src/generated/protocol.dart' as _ippdv4lq;
import 'package:serverpod/serverpod.dart' as _is;

abstract class AiChatReply
    implements _is.SerializableModel, _is.ProtocolSerialization {
  AiChatReply._({
    required this.reply,
    required this.suggestions,
  });

  factory AiChatReply({
    required String reply,
    required List<String> suggestions,
  }) = _AiChatReplyImpl;

  factory AiChatReply.fromJson(Map<String, dynamic> jsonSerialization) {
    return AiChatReply(
      reply: jsonSerialization['reply'] as String,
      suggestions: _ippdv4lq.Protocol().deserialize<List<String>>(
        jsonSerialization['suggestions'],
      ),
    );
  }

  String reply;

  List<String> suggestions;

  /// Returns a shallow copy of this [AiChatReply]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  AiChatReply copyWith({
    String? reply,
    List<String>? suggestions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AiChatReply',
      'reply': reply,
      'suggestions': suggestions.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AiChatReply',
      'reply': reply,
      'suggestions': suggestions.toJson(),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _AiChatReplyImpl extends AiChatReply {
  _AiChatReplyImpl({
    required String reply,
    required List<String> suggestions,
  }) : super._(
         reply: reply,
         suggestions: suggestions,
       );

  /// Returns a shallow copy of this [AiChatReply]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  AiChatReply copyWith({
    String? reply,
    List<String>? suggestions,
  }) {
    return AiChatReply(
      reply: reply ?? this.reply,
      suggestions: suggestions ?? this.suggestions.map((e0) => e0).toList(),
    );
  }
}
