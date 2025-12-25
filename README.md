# Mint AI 🟢

**Mint AI** هو تطبيق Flutter يستخدم **BLoC architecture + Singleton pattern** لإدارة الحالة وواجهة تفاعلية ذكية تعتمد على الـ AI.

---

## 🧩 الميزات

* إدارة حالة متقدمة باستخدام **Flutter BLoC**.
* **Singleton** لإدارة خدمات الـ AI أو الـ repository لضمان وجود نسخة واحدة فقط.
* دعم **Chat AI** مع واجهة حديثة وعرض أكواد **highlighted** ونسخها بسهولة.
* تصميم **Dark / Modern UI** مناسب لمستخدمي Dark Mode.
* Retry mechanism للطلبات الفاشلة مع زر **Retry**.

---

## 🏗️ الهيكلية

```
lib/
 ├─ core/
 │   ├─ error/                 # التعامل مع الفشل و الـ Failures
 │   ├─ styles/                # ألوان و Theme
 │   └─ utils/                 # Extensions و Helpers
 │       └─ service_locator.dart  # Singleton & DI
 │
 ├─ features/
 │   ├─ auth/                  # تسجيل دخول، تسجيل مستخدم
 │   ├─ chat/
 │   │   ├─ data/
 │   │   │   ├─ datasources/   # AI Remote Data Source
 │   │   │   └─ repositories/  # Chat / Gemini Repository
 │   │   ├─ domain/
 │   │   │   ├─ entities/      # AI Message Model
 │   │   │   └─ repositories/  # Abstract Repos
 │   │   ├─ usecases/          # SendPrompt
 │   │   └─ presentation/
 │   │       ├─ cubit/         # ChatCubit + ChatState
 │   │       └─ pages/         # ChatPage, HomePage
 │   │       └─ widgets/       # InputField, MessageBubble, AIResponseRenderer
 │
 └─ main.dart
```

---

## 🛠️ الاعتمادات

* Flutter 3.x
* [flutter_bloc](https://pub.dev/packages/flutter_bloc)
* [equatable](https://pub.dev/packages/equatable)
* [http](https://pub.dev/packages/http)
* [myflyn/core](lib/core) لموحدات الألوان والـ Utils

---

## ⚡ Setup

1. **Clone المشروع**

```bash
git clone https://github.com/username/mint_ai.git
cd mint_ai
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Run التطبيق**

```bash
flutter run
```

---

## 🧠 استخدام Singleton + BLoC

### Singleton example:

```dart
class AIService {
  AIService._privateConstructor();

  static final AIService _instance = AIService._privateConstructor();

  static AIService get instance => _instance;

  Future<String> generateResponse(String prompt) async {
    // الاتصال بـ API
  }
}
```

### Bloc usage:

```dart
class ChatCubit extends Cubit<ChatState> {
  final AIService aiService;

  ChatCubit({required this.aiService}) : super(ChatInitial());

  void send(String message) async {
    emit(ChatLoading());
    try {
      final response = await aiService.generateResponse(message);
      emit(ChatSuccess(response));
    } catch (_) {
      emit(ChatError("Something went wrong!"));
    }
  }
}
```

**مثال الاستخدام في UI:**

```dart
final chatCubit = ChatCubit(aiService: AIService.instance);

BlocBuilder<ChatCubit, ChatState>(
  bloc: chatCubit,
  builder: (context, state) {
    if (state is ChatLoading) return CircularProgressIndicator();
    if (state is ChatError) return Text(state.message);
    if (state is ChatSuccess) return Text(state.response);
    return const SizedBox();
  },
)
```

---

## 🎨 تصميم حديث

* InputField **Floating Glass**
* Dark Mode متكامل
* Code Blocks مع **نسخ الكود**
* Retry Mechanism عند الخطأ

---

## 📌 ملاحظات

* تأكد من وضع **API Key** الخاص بك في الـ Singleton قبل إرسال الطلبات.
* تم اعتماد **BLoC + Singleton** لتسهيل إعادة الاستخدام والاختبار.
* كل Widget قابل للتخصيص مع **Padding, Colors, Radius** لتسهيل التطوير المستقبلي.
