import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  final String _baseUrl = 'https://api.openai.com/v1';
  final String _apiKey;
  
  AIService(this._apiKey);

  /// Kişiselleştirilmiş müfredat oluştur
  Future<Map<String, dynamic>> generateCurriculum({
    required String language,
    required String concept,
    required String goal,
    required String level,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'temperature': 0.7,
          'messages': [
            {
              'role': 'system',
              'content': 'Sen uzman bir dilbilimci ve müfredat tasarımcısısın. JSON formatında yanıt ver.'
            },
            {
              'role': 'user',
              'content': 'Dil: $language, Seviye: $level, Konsept: $concept, Hedef: $goal. 7 senaryoluk müfredat oluştur.'
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        
        try {
          return jsonDecode(content);
        } catch (e) {
          return _createFallbackCurriculum(language, concept, level);
        }
      } else {
        throw Exception('API Hatası: ${response.statusCode}');
      }
    } catch (e) {
      print('Müfredat oluşturma hatası: $e');
      return _createFallbackCurriculum(language, concept, level);
    }
  }

  /// Diyalog simülasyonu oluştur
  Future<Map<String, dynamic>> generateDialogue({
    required String language,
    required String scenario,
    required String userLevel,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'temperature': 0.8,
          'messages': [
            {
              'role': 'system',
              'content': 'Gerçekçi diyaloglar oluştur. JSON formatında yanıt ver.'
            },
            {
              'role': 'user',
              'content': 'Dil: $language, Senaryo: $scenario, Seviye: $userLevel. Diyalog oluştur.'
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        
        try {
          return jsonDecode(content);
        } catch (e) {
          return _createFallbackDialogue(language, scenario);
        }
      } else {
        throw Exception('API Hatası: ${response.statusCode}');
      }
    } catch (e) {
      print('Diyalog oluşturma hatası: $e');
      return _createFallbackDialogue(language, scenario);
    }
  }

  /// Kullanıcı cevabını değerlendir
  Future<Map<String, dynamic>> evaluateUserResponse({
    required String language,
    required String expectedPhrase,
    required String userResponse,
    required String context,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'temperature': 0.5,
          'messages': [
            {
              'role': 'system',
              'content': 'Nazik geri bildirim ver. JSON formatında yanıt ver.'
            },
            {
              'role': 'user',
              'content': 'Dil: $language, Beklenen: $expectedPhrase, Kullanıcı: $userResponse, Bağlam: $context'
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        
        try {
          return jsonDecode(content);
        } catch (e) {
          return _createFallbackFeedback(expectedPhrase, userResponse);
        }
      } else {
        throw Exception('API Hatası: ${response.statusCode}');
      }
    } catch (e) {
      print('Değerlendirme hatası: $e');
      return _createFallbackFeedback(expectedPhrase, userResponse);
    }
  }

  /// Türkçe fonetik okunuş oluştur
  Future<String> generatePhonetic({
    required String language,
    required String text,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_apiKey',
        },
        body: jsonEncode({
          'model': 'gpt-3.5-turbo',
          'temperature': 0.3,
          'messages': [
            {
              'role': 'system',
              'content': 'Sadece Türkçe harflerle okunuş ver. Sadece okunuşu yaz.'
            },
            {
              'role': 'user',
              'content': '$language dilindeki "$text" cümlesinin Türkçe okunuşunu ver.'
            }
          ],
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'].trim();
      } else {
        throw Exception('API Hatası: ${response.statusCode}');
      }
    } catch (e) {
      print('Fonetik oluşturma hatası: $e');
      return '[okunuş mevcut değil]';
    }
  }

  Map<String, dynamic> _createFallbackCurriculum(
    String language,
    String concept,
    String level,
  ) {
    return {
      'scenarios': [
        {
          'id': 'scenario_001',
          'title': 'Havaalanı & Sınır Kapısı',
          'description': 'Pasaport kontrolünden geçmeyi öğreneceksin.',
          'icon': '✈️',
          'order': 1,
          'lessons': [
            {
              'id': 'lesson_001',
              'title': 'Pasaport Kontrolü',
              'phrases': [
                {
                  'original': 'I\'m here for tourism.',
                  'phonetic': '[aym hiyır for turizm]',
                  'translation': 'Turizm için buradayım.',
                  'cultural_note': 'Her zaman dönüş biletini hazır bulundur.'
                }
              ]
            }
          ]
        }
      ]
    };
  }

  Map<String, dynamic> _createFallbackDialogue(
    String language,
    String scenario,
  ) {
    return {
      'scenario_description': scenario,
      'dialogue': [
        {
          'speaker': 'NPC',
          'text': 'Hello!',
          'phonetic': '[hello]',
          'translation': 'Merhaba!'
        }
      ]
    };
  }

  Map<String, dynamic> _createFallbackFeedback(
    String expected,
    String userResponse,
  ) {
    return {
      'is_correct': false,
      'feedback': 'Daha iyi bir yol var. Tekrar dene!',
      'correct_phrase': expected,
      'phonetic': '[okunuş mevcut değil]',
      'translation': 'Türkçe anlam',
      'explanation': 'Bu kalıbı kullanarak daha doğal konuşabilirsin.',
      'encouragement': 'Harika gidiyorsun! Devam et!'
    };
  }
}
