import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/ai_message.dart';
import '../../domain/usecases/send_prompt.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final SendPrompt sendPrompt;

  ChatCubit(this.sendPrompt)
    : super(ChatState(messages: [], loading: false, hasError: false));
  String lastPrompt = '';
  Future<void> send(String text) async {
    if (text.trim().isEmpty && lastPrompt.isEmpty) return;
    lastPrompt = text.isEmpty ? lastPrompt : text;
    final user = AIMessage(
      raw: text.isEmpty ? lastPrompt : text,
      isUser: true,
      hasError: false,
    );

    emit(
      state.copyWith(
        messages: [...state.messages, user],
        loading: true,
        hasError: false,
      ),
    );

    final Either<Failure, AIMessage> result = await sendPrompt(
      text.isEmpty ? lastPrompt : text,
    );

    result.fold(
      (failure) {
        emit(
          state.copyWith(
            messages: [
              ...state.messages,
              AIMessage(hasError: true, raw: failure.message, isUser: false),
            ],
            loading: false,
          ),
        );
      },
      (aiMessage) {
        emit(
          state.copyWith(
            messages: [...state.messages, aiMessage],
            loading: false,
            hasError: false,
          ),
        );
      },
    );
  }
}
