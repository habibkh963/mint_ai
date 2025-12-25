import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class GeminiRepository {
  Future<Either<Failure, String>> sendPrompt(String prompt);
}
