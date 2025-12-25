import 'package:equatable/equatable.dart';
import '../../domain/entities/ai_message.dart';

class ChatState {
  final List<AIMessage> messages;
  final bool loading;
  final bool hasError;
  ChatState({
    required this.messages,
    required this.loading,
    required this.hasError,
  });

  ChatState copyWith({
    List<AIMessage>? messages,
    bool? loading,
    bool? hasError,
  }) => ChatState(
    messages: messages ?? this.messages,
    loading: loading ?? this.loading,
    hasError: hasError ?? this.hasError,
  );
}
