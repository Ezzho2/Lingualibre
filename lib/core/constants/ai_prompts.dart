class AIPrompts {
  static String curriculumPrompt({
    required String language,
    required String concept,
    required String goal,
    required String level,
  }) {
    return '''
Sen uzman bir dilbilimci ve müfredat tasarımcısısın.

KULLANICI PROFİLİ:
- Dil: $language
- Seviye: $level
- Konsept: $concept
- Hedef: $goal

KURALLAR:
1. Günlük hayatta kullanılan kalıplaşmış cümlelere odaklan
2. Her senaryo 5 dersten oluşsun
3. Her ders 3-5 kalıp cümle içersin
4. Türkçe okunuş (fonetik) ekle
5. Kültürel notlar ekle
6. JSON formatında yanıt ver

7 senaryoluk müfredat oluştur.
''';
  }

  static String dialoguePrompt({
    required String language,
    required String scenario,
    required String level,
  }) {
    return '''
Gerçekçi diyaloglar oluştur.

DİL: $language
SENARYO: $scenario
SEVİYE: $level

KURALLAR:
1. Doğal, sokak ağzına yakın cümleler
2. Her cümlenin Türkçe okunuşunu ekle
3. Kültürel bağlam ekle
4. JSON formatında yanıt ver
''';
  }

  static String feedbackPrompt({
    required String language,
    required String expected,
    required String userResponse,
    required String context,
  }) {
    return '''
Nazik geri bildirim ver.

DİL: $language
BAĞLAM: $context
BEKLENEN: $expected
KULLANICI: $userResponse

KURALLAR:
1. Asla "yanlış" deme
2. Motive edici ol
3. Doğru kalıbı göster
4. JSON formatında yanıt ver
''';
  }
}
