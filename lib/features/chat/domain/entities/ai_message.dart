class AIMessage {
  final String raw;
  final bool isUser;
  final bool hasError;

  AIMessage({required this.raw, required this.hasError, required this.isUser});
}
