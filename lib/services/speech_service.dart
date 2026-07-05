import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';

class SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  final FlutterTts _tts = FlutterTts();
  bool _isInitialized = false;
  String _currentLanguage = 'en-US';

  Future<void> initialize({String language = 'en-US'}) async {
    if (!_isInitialized) {
      await _speech.initialize(
        onError: (error) => print('Speech recognition error: $error'),
        onStatus: (status) => print('Speech recognition status: $status'),
      );
      
      _currentLanguage = language;
      await _tts.setLanguage(language);
      await _tts.setSpeechRate(0.5);
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      
      _isInitialized = true;
    }
  }

  Future<void> changeLanguage(String language) async {
    _currentLanguage = language;
    await _tts.setLanguage(language);
  }

  Future<String?> listen({
    String? localeId,
    Duration timeout = const Duration(seconds: 5),
  }) async {
    await initialize(language: localeId ?? _currentLanguage);
    
    bool available = await _speech.hasPermission;
    if (!available) {
      print('Mikrofon izni yok');
      return null;
    }

    String? result;
    bool isListening = false;

    await _speech.listen(
      onResult: (val) {
        result = val.recognizedWords;
      },
      localeId: localeId ?? _currentLanguage,
      listenMode: stt.ListenMode.confirmation,
      cancelOnError: true,
      partialResults: false,
      onSoundLevelChange: (level) {
        // Ses seviyesi değişimi
      },
    );

    isListening = true;

    await Future.delayed(timeout);
    
    if (isListening) {
      await _speech.stop();
    }

    return result;
  }

  Future<void> speak(String text, {String? language}) async {
    await initialize(language: language ?? _currentLanguage);
    
    if (language != null && language != _currentLanguage) {
      await _tts.setLanguage(language);
      _currentLanguage = language;
    }
    
    await _tts.speak(text);
  }

  Future<void> stop() async {
    await _tts.stop();
  }

  Future<bool> isAvailable() async {
    await initialize();
    return await _speech.hasPermission;
  }

  Future<List<stt.LocaleName>> getLocales() async {
    await initialize();
    return await _speech.locales();
  }
}
