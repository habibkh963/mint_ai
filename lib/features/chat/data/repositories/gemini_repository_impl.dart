import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../domain/repositories/gemini_repository.dart';
import '../datasources/gemini_remote_data_source.dart';

class GeminiRepositoryImpl implements GeminiRepository {
  final GptRemoteDataSource remote;

  GeminiRepositoryImpl({required this.remote});

  @override
  Future<Either<Failure, String>> sendPrompt(String prompt) async {
    return await remote.generateText(prompt);
  }
}
