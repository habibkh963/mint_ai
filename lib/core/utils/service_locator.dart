import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;

import '../../features/chat/data/datasources/gemini_remote_data_source.dart';
import '../../features/chat/data/repositories/gemini_repository_impl.dart';
import '../../features/chat/domain/repositories/gemini_repository.dart';
import '../../features/chat/domain/usecases/send_prompt.dart';
import '../../features/chat/presentation/cubit/chat_cubit.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator(String apiKey) async {
  // External
  sl.registerLazySingleton<http.Client>(() => http.Client());

  // Data source
  sl.registerLazySingleton<GptRemoteDataSource>(
    () => GptRemoteDataSourceImpl(client: sl(), apiKey: apiKey),
  );

  // Repository
  sl.registerLazySingleton<GeminiRepository>(
    () => GeminiRepositoryImpl(remote: sl<GptRemoteDataSource>()),
  );

  // Usecase
  sl.registerLazySingleton<SendPrompt>(
    () => SendPrompt(sl<GeminiRepository>()),
  );

  // Cubit
  sl.registerFactory<ChatCubit>(() => ChatCubit(sl<SendPrompt>()));
}
