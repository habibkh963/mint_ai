import 'dart:convert';
import 'dart:developer';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;

import '../../../../core/error/failures.dart';
import '../../../../core/error/failure_mapper.dart';

abstract class GptRemoteDataSource {
  Future<Either<Failure, String>> generateText(String prompt);
}

class GptRemoteDataSourceImpl implements GptRemoteDataSource {
  final http.Client client;
  final String apiKey;

  GptRemoteDataSourceImpl({required this.client, required this.apiKey});

  @override
  Future<Either<Failure, String>> generateText(String prompt) async {
    try {
      final url = Uri.parse(
        "https://router.huggingface.co/v1/chat/completions",
      );

      final response = await client.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $apiKey",
        },
        body: jsonEncode({
          "model": "HuggingFaceH4/zephyr-7b-beta:featherless-ai",
          "messages": [
            {"role": "user", "content": prompt},
          ],
          "stream": false,
        }),
      );

      if (response.statusCode == 200) {
        log(response.body.toString());
        final jsonBody = jsonDecode(response.body);

        final text = jsonBody['choices']?[0]?['message']?['content'] ?? '';
        return Right(text);
      } else {
        log(response.body.toString());
        return Left(
          mapExceptionToFailure(
            "GPT error: ${response.statusCode} ${response.body}",
          ),
        );
      }
    } catch (e) {
      log(e.toString());
      final msg = e.toString();

      if (msg.contains('429')) {
        return const Left(QuotaFailure('Too many requests. Please wait ⏳'));
      }

      if (msg.contains('401')) {
        return const Left(ServerFailure('Unauthorized: Invalid API Key'));
      }

      return const Left(UnknownFailure('Unexpected error occurred'));
    }
  }
}
