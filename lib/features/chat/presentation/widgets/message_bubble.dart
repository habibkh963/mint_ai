import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mintai/features/chat/presentation/cubit/chat_cubit.dart';

import '../../../../core/styles/app_colors.dart';
import '../../domain/entities/ai_message.dart';
import 'ai_response_renderer.dart';

class MessageBubble extends StatelessWidget {
  final AIMessage message;

  const MessageBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color:
              message.isUser ? AppColors.mint.withAlpha(120) : Colors.grey[900],
          borderRadius: BorderRadius.circular(12),
        ),
        child:
            message.isUser
                ? Text(message.raw, style: TextStyle(color: Colors.white))
                : AIResponseRenderer(
                  raw: message.raw,
                  hasError: message.hasError,
                  onRetry: () {
                    context.read<ChatCubit>().send('');
                  },
                ),
      ),
    );
  }
}
