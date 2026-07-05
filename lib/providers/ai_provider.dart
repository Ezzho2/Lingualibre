import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lingualibre/services/ai_service.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// AI service provider
final aiServiceProvider = Provider<AIService>((ref) {
  final apiKey = dotenv.env['OPENAI_API_KEY'] ?? '';
  return AIService(apiKey);
});

// Generate curriculum provider
final generateCurriculumProvider = FutureProvider.autoDispose.family<Map<String, dynamic>, Map<String, String>>((ref, params) async {
  final aiService = ref.watch(aiServiceProvider);
  
  return await aiService.generateCurriculum(
    language: params['language']!,
    concept: params['concept']!,
    goal: params['goal']!,
    level: params['level'] ?? 'A1',
  );
});

// Generate dialogue provider
final generateDialogueProvider = FutureProvider.autoDispose.family<Map<String, dynamic>, Map<String, String>>((ref, params) async {
  final aiService = ref.watch(aiServiceProvider);
  
  return await aiService.generateDialogue(
    language: params['language']!,
    scenario: params['scenario']!,
    userLevel: params['level'] ?? 'A1',
  );
}, (params) => '${params['language']}-${params['scenario']}');

// Evaluate user response provider
final evaluateResponseProvider = FutureProvider.autoDispose.family<Map<String, dynamic>, Map<String, String>>((ref, params) async {
  final aiService = ref.watch(aiServiceProvider);
  
  return await aiService.evaluateUserResponse(
    language: params['language']!,
    expectedPhrase: params['expected']!,
    userResponse: params['userResponse']!,
    context: params['context'] ?? '',
  );
}, (params) => '${params['language']}-${params['expected']}');

// Generate phonetic provider
final generatePhoneticProvider = FutureProvider.autoDispose.family<String, Map<String, String>>((ref, params) async {
  final aiService = ref.watch(aiServiceProvider);
  
  return await aiService.generatePhonetic(
    language: params['language']!,
    text: params['text']!,
  );
}, (params) => '${params['language']}-${params['text']}');
