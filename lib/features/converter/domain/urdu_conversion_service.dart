import 'conversion_mode.dart';

/// Offline starter conversion engine.
///
/// Roman Urdu is transliterated using a character map and common-word
/// overrides. English is translated only when a phrase exists in the
/// built-in phrase dictionary. This is intentionally honest: full,
/// context-aware English translation needs a much larger language model
/// or a translation service.
class UrduConversionService {
  const UrduConversionService();

  static const Map<String, String> _englishPhrases = {
    'i am a boy': 'میں ایک لڑکا ہوں',
    'i am a girl': 'میں ایک لڑکی ہوں',
    'how are you': 'آپ کیسے ہیں؟',
    'how are you?': 'آپ کیسے ہیں؟',
    'what is your name': 'آپ کا نام کیا ہے؟',
    'what is your name?': 'آپ کا نام کیا ہے؟',
    'my name is': 'میرا نام ہے',
    'thank you': 'آپ کا شکریہ',
    'good morning': 'صبح بخیر',
    'good night': 'شب بخیر',
    'goodbye': 'خدا حافظ',
    'i love you': 'میں آپ سے محبت کرتا ہوں',
    'please help me': 'براہ کرم میری مدد کریں',
    'where are you': 'آپ کہاں ہیں؟',
    'i am fine': 'میں ٹھیک ہوں',
    'i am learning urdu': 'میں اردو سیکھ رہا ہوں',
    'welcome': 'خوش آمدید',
    'yes': 'جی ہاں',
    'no': 'نہیں',
  };

  static const Map<String, String> _words = {
    'main': 'میں',
    'mein': 'میں',
    'ma': 'میں',
    'm': 'میں',
    'aap': 'آپ',
    'ap': 'آپ',
    'tum': 'تم',
    'mera': 'میرا',
    'meri': 'میری',
    'mere': 'میرے',
    'naam': 'نام',
    'nam': 'نام',
    'hai': 'ہے',
    'hain': 'ہیں',
    'hoon': 'ہوں',
    'hun': 'ہوں',
    'hon': 'ہوں',
    'ho': 'ہو',
    'tha': 'تھا',
    'thi': 'تھی',
    'the': 'تھے',
    'aur': 'اور',
    'or': 'اور',
    'ka': 'کا',
    'ki': 'کی',
    'ke': 'کے',
    'ko': 'کو',
    'se': 'سے',
    'par': 'پر',
    'ye': 'یہ',
    'yah': 'یہ',
    'woh': 'وہ',
    'wo': 'وہ',
    'kia': 'کیا',
    'kya': 'کیا',
    'kyun': 'کیوں',
    'kab': 'کب',
    'kahan': 'کہاں',
    'kesay': 'کیسے',
    'kaise': 'کیسے',
    'acha': 'اچھا',
    'achha': 'اچھا',
    'theek': 'ٹھیک',
    'thik': 'ٹھیک',
    'bohat': 'بہت',
    'buhat': 'بہت',
    'shukriya': 'شکریہ',
    'meharbani': 'مہربانی',
    'madad': 'مدد',
    'karo': 'کرو',
    'karen': 'کریں',
    'karta': 'کرتا',
    'karti': 'کرتی',
    'kar': 'کر',
    'raha': 'رہا',
    'rahi': 'رہی',
    'rahe': 'رہے',
    'larka': 'لڑکا',
    'ladka': 'لڑکا',
    'larki': 'لڑکی',
    'ladki': 'لڑکی',
    'bachay': 'بچے',
    'bacha': 'بچہ',
    'ghar': 'گھر',
    'pani': 'پانی',
    'paisa': 'پیسہ',
    'kitab': 'کتاب',
    'school': 'اسکول',
    'kaam': 'کام',
    'waqt': 'وقت',
    'dost': 'دوست',
    'zindagi': 'زندگی',
    'mohabbat': 'محبت',
    'pyar': 'پیار',
    'allah': 'اللہ',
    'khuda': 'خدا',
    'urdu': 'اردو',
    'english': 'انگریزی',
    'likho': 'لکھو',
    'likhna': 'لکھنا',
    'parho': 'پڑھو',
    'parhna': 'پڑھنا',
    'samajh': 'سمجھ',
    'samajhta': 'سمجھتا',
    'samajhti': 'سمجھتی',
    'nahi': 'نہیں',
    'nahin': 'نہیں',
    'han': 'ہاں',
    'haan': 'ہاں',
    'ji': 'جی',
    'ab': 'اب',
    'aaj': 'آج',
    'kal': 'کل',
    'subah': 'صبح',
    'raat': 'رات',
    'din': 'دن',
    'khana': 'کھانا',
  };

  static const Map<String, String> _letters = {
    'aa': 'ا',
    'a': 'ا',
    'b': 'ب',
    'bh': 'بھ',
    'c': 'ک',
    'ch': 'چ',
    'd': 'د',
    'dh': 'دھ',
    'e': 'ے',
    'ee': 'ی',
    'i': 'ی',
    'f': 'ف',
    'g': 'گ',
    'gh': 'غ',
    'h': 'ہ',
    'j': 'ج',
    'k': 'ک',
    'kh': 'خ',
    'l': 'ل',
    'm': 'م',
    'n': 'ن',
    'o': 'و',
    'oo': 'و',
    'p': 'پ',
    'ph': 'پھ',
    'q': 'ق',
    'r': 'ر',
    's': 'س',
    'sh': 'ش',
    't': 'ت',
    'th': 'تھ',
    'u': 'و',
    'v': 'و',
    'w': 'و',
    'y': 'ی',
    'z': 'ز',
    'zh': 'ژ',
    'x': 'کس',
  };

  String convert(String input, {ConversionMode mode = ConversionMode.auto}) {
    final trimmed = input.trim();
    if (trimmed.isEmpty) return '';

    if (mode != ConversionMode.romanUrdu) {
      final exact = _englishPhrases[trimmed.toLowerCase()];
      if (exact != null) return exact;
    }
    if (mode == ConversionMode.english) {
      return _englishPhrases[trimmed.toLowerCase()] ?? trimmed;
    }

    final tokens = RegExp(r"[A-Za-z']+|[0-9]+|[^A-Za-z0-9]+")
        .allMatches(input)
        .map((match) => match.group(0)!)
        .toList();

    return tokens.map((token) {
      if (!RegExp(r"^[A-Za-z']+$").hasMatch(token)) return token;
      final lower = token.toLowerCase();
      if (_words.containsKey(lower)) return _words[lower]!;
      return _transliterateWord(lower);
    }).join();
  }

  String _transliterateWord(String word) {
    final result = StringBuffer();
    var index = 0;
    while (index < word.length) {
      String? matched;
      for (var length = 3; length >= 1; length--) {
        if (index + length <= word.length) {
          final candidate = word.substring(index, index + length);
          if (_letters.containsKey(candidate)) {
            matched = candidate;
            break;
          }
        }
      }
      if (matched == null) {
        result.write(word[index]);
        index++;
      } else {
        result.write(_letters[matched]);
        index += matched.length;
      }
    }
    return result.toString();
  }
}
