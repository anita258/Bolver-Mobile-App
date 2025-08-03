import 'package:get/get.dart';

class FaqController extends GetxController {
  final messages = [
    {"text": "Hello, good morning.", "isSentByMe": false, "time": "08:30 AM"},
    {
      "text": "I am a customer service, Is there anything I can help you with?",
      "isSentByMe": false,
      "time": "08:31 AM"
    },
    {
      "text": "Hi, I'm having problems with my orders & payment.",
      "isSentByMe": true,
      "time": "08:32 AM"
    },
    {"text": "Can you help me?", "isSentByMe": true, "time": "08:33 AM"},
    {"text": "Of course...", "isSentByMe": false, "time": "08:34 AM"},
    {
      "text":
          "Can you tell me the problem you are having? so I can help solve it.",
      "isSentByMe": false,
      "time": "08:35 AM"
    },
  ].obs;
}
