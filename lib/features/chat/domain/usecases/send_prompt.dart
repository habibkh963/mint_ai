import 'package:dartz/dartz.dart';
import 'package:mintai/features/chat/domain/repositories/gemini_repository.dart';

import '../../../../core/error/failures.dart';
import '../entities/ai_message.dart';

class SendPrompt {
  final GeminiRepository repo;

  SendPrompt(this.repo);

  Future<Either<Failure, AIMessage>> call(String prompt) async {
    final reply = await repo.sendPrompt(prompt);
    return reply.map(
      (response) => AIMessage(raw: response, isUser: false, hasError: false),
    );
  }
}
