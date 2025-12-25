import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mintai/core/styles/app_colors.dart';
import 'package:mintai/core/utils/extension/build_context_extensions/build_context_extensions.dart';
import 'package:mintai/core/utils/extension/sized_box_extensions/sized_box_extensions.dart';

import '../../../../core/utils/service_locator.dart';
import '../cubit/chat_cubit.dart';
import '../cubit/chat_state.dart';
import '../widgets/input_field.dart';
import '../widgets/message_bubble.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ChatCubit>(),
      child: Scaffold(
        appBar: AppBar(
          title: Text("Mint.AI", style: context.text.titleLarge),
          backgroundColor: context.theme.primaryColor,
          centerTitle: true,
        ),
        body: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.all(16),
                    itemCount: state.messages.length,
                    itemBuilder:
                        (ctx, i) => MessageBubble(message: state.messages[i]),
                  ),
                ),
                if (state.loading)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      10.kw,
                      CircularProgressIndicator(
                        constraints: BoxConstraints.tight(Size(20, 20)),
                        backgroundColor: AppColors.mint,
                      ),
                    ],
                  ),
                const InputField(),
              ],
            );
          },
        ),
      ),
    );
  }
}
