import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  static const String _languageKey = 'selected_language';
  
  String _currentLanguage = 'English';
  bool _isLoading = false;
  
  String get currentLanguage => _currentLanguage;
  bool get isLoading => _isLoading;
  
  // Supported Indian Languages
  static const List<String> supportedLanguages = [
    'English',
    'Hindi',
    'Telugu',
    'Tamil',
    'Kannada',
    'Malayalam',
    'Marathi',
    'Gujarati',
    'Bengali',
    'Punjabi',
    'Odia',
    'Assamese',
    'Manipuri',
    'Konkani',
    'Sanskrit',
    'Urdu',
  ];
  
  LanguageProvider() {
    _loadSavedLanguage();
  }
  
  Future<void> _loadSavedLanguage() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      final prefs = await SharedPreferences.getInstance();
      final savedLanguage = prefs.getString(_languageKey);
      
      if (savedLanguage != null && supportedLanguages.contains(savedLanguage)) {
        _currentLanguage = savedLanguage;
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  Future<void> changeLanguage(String language) async {
    if (!supportedLanguages.contains(language)) {
      return;
    }
    
    try {
      _isLoading = true;
      notifyListeners();
      
      _currentLanguage = language;
      
      // Save to local storage
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_languageKey, language);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Get localized text based on current language
  String getLocalizedText(Map<String, String> translations) {
    return translations[_currentLanguage] ?? translations['English'] ?? '';
  }
  
  // Get localized app name
  String get appName {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'आरोग्य सेवा';
      case 'Telugu':
        return 'ఆరోగ్య సేవలు';
      case 'Tamil':
        return 'சுகாதார சேவைகள்';
      case 'Kannada':
        return 'ಆರೋಗ್ಯ ಸೇವೆಗಳು';
      case 'Malayalam':
        return 'ആരോഗ്യ സേവനങ്ങൾ';
      case 'Marathi':
        return 'आरोग्य सेवा';
      case 'Gujarati':
        return 'આરોગ્ય સેવાઓ';
      case 'Bengali':
        return 'স্বাস্থ্য সেবা';
      case 'Punjabi':
        return 'ਸਿਹਤ ਸੇਵਾਵਾਂ';
      case 'Odia':
        return 'ସ୍ୱାସ୍ଥ୍ୟ ସେବା';
      case 'Assamese':
        return 'স্বাস্থ্য সেৱা';
      case 'Manipuri':
        return 'স্বাস্থ্য সেবা';
      case 'Konkani':
        return 'आरोग्य सेवा';
      case 'Sanskrit':
        return 'आरोग्यसेवा';
      case 'Urdu':
        return 'صحت کی خدمات';
      default:
        return 'Health Services';
    }
  }
  
  // Get localized welcome message
  String get welcomeMessage {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'स्वागत है! आपकी स्वास्थ्य सेवाएं आपकी उंगलियों पर';
      case 'Telugu':
        return 'స్వాగతం! మీ ఆరోగ్య సేవలు మీ వేళ్ల మీద';
      case 'Tamil':
        return 'வரவேற்கிறோம்! உங்கள் சுகாதார சேவைகள் உங்கள் விரல்களில்';
      case 'Kannada':
        return 'ಸುಸ್ವಾಗತ! ನಿಮ್ಮ ಆರೋಗ್ಯ ಸೇವೆಗಳು ನಿಮ್ಮ ಬೆರಳುಗಳಲ್ಲಿ';
      case 'Malayalam':
        return 'സ്വാഗതം! നിങ്ങളുടെ ആരോഗ്യ സേവനങ്ങൾ നിങ്ങളുടെ വിരലുകളിൽ';
      case 'Marathi':
        return 'स्वागत आहे! तुमच्या आरोग्य सेवा तुमच्या बोटांवर';
      case 'Gujarati':
        return 'સ્વાગત છે! તમારી આરોગ્ય સેવાઓ તમારી આંગળીઓ પર';
      case 'Bengali':
        return 'স্বাগতম! আপনার স্বাস্থ্য সেবা আপনার আঙুলে';
      case 'Punjabi':
        return 'ਸੁਆਗਤ ਹੈ! ਤੁਹਾਡੀਆਂ ਸਿਹਤ ਸੇਵਾਵਾਂ ਤੁਹਾਡੀਆਂ ਉਂਗਲਾਂ ਤੇ';
      case 'Odia':
        return 'ସ୍ୱାଗତ! ଆପଣଙ୍କ ସ୍ୱାସ୍ଥ୍ୟ ସେବା ଆପଣଙ୍କ ଆଙ୍ଗୁଠିରେ';
      case 'Assamese':
        return 'স্বাগতম! আপোনাৰ স্বাস্থ্য সেৱা আপোনাৰ আঙুলিত';
      case 'Manipuri':
        return 'স্বাগতম! নিংসিংগী স্বাস্থ্য সেবা নিংসিংগী আঙুলত';
      case 'Konkani':
        return 'स्वागत! तुमची आरोग्य सेवा तुमच्या बोटांनी';
      case 'Sanskrit':
        return 'स्वागतम्! तव आरोग्यसेवा तव अङ्गुलिषु';
      case 'Urdu':
        return 'خوش آمدید! آپ کی صحت کی خدمات آپ کی انگلیوں پر';
      default:
        return 'Welcome! Your health services at your fingertips';
    }
  }
  
  // Get localized emergency message
  String get emergencyMessage {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'आपातकालीन स्थिति में तुरंत सहायता प्राप्त करें';
      case 'Telugu':
        return 'తక్షణ సహాయం పొందండి';
      case 'Tamil':
        return 'அவசர சூழ்நிலையில் உடனடி உதவி பெறுங்கள்';
      case 'Kannada':
        return 'ತುರ್ತು ಪರಿಸ್ಥಿತಿಯಲ್ಲಿ ತಕ್ಷಣ ಸಹಾಯ ಪಡೆಯಿರಿ';
      case 'Malayalam':
        return 'അടിയന്തിര സാഹചര്യത്തിൽ ഉടനടി സഹായം നേടുക';
      case 'Marathi':
        return 'आणीबाणीच्या परिस्थितीत त्वरित मदत मिळवा';
      case 'Gujarati':
        return 'કટોકટીની પરિસ્થિતિમાં તરત મદદ મેળવો';
      case 'Bengali':
        return 'জরুরি অবস্থায় তৎক্ষণাৎ সাহায্য পান';
      case 'Punjabi':
        return 'ਜ਼ਰੂਰੀ ਸਥਿਤੀ ਵਿੱਚ ਤੁਰੰਤ ਮਦਦ ਪ੍ਰਾਪਤ ਕਰੋ';
      case 'Odia':
        return 'ଜରୁରୀ ପରିସ୍ଥିତିରେ ତୁରନ୍ତ ସହାୟତା ପାଆନ୍ତୁ';
      case 'Assamese':
        return 'জৰুৰী পৰিস্থিতিত তৎক্ষণাৎ সহায় লাভ কৰক';
      case 'Manipuri':
        return 'জরুরী অৱস্থাত তৎক্ষণাৎ সহায় লাভ কৰক';
      case 'Konkani':
        return 'आणीबाणीच्या परिस्थितीत त्वरित मदत मिळवा';
      case 'Sanskrit':
        return 'आपत्काले तत्कालं साहाय्यं प्राप्नुहि';
      case 'Urdu':
        return 'ہنگامی صورت حال میں فوری مدد حاصل کریں';
      default:
        return 'Get immediate help in emergency situations';
    }
  }
  
  // Get localized first aid message
  String get firstAidMessage {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'प्राथमिक चिकित्सा के लिए तुरंत मार्गदर्शन';
      case 'Telugu':
        return 'తొలి సహాయం కోసం తక్షణ మార్గదర్శకత్వం';
      case 'Tamil':
        return 'முதல் உதவிக்கு உடனடி வழிகாட்டுதல்';
      case 'Kannada':
        return 'ಮೊದಲ ಸಹಾಯಕ್ಕಾಗಿ ತಕ್ಷಣ ಮಾರ್ಗದರ್ಶನ';
      case 'Malayalam':
        return 'ആദ്യ സഹായത്തിനായി ഉടനടി മാർഗ്ഗനിർദ്ദേശം';
      case 'Marathi':
        return 'प्राथमिक उपचारासाठी त्वरित मार्गदर्शन';
      case 'Gujarati':
        return 'પ્રથમ સહાય માટે તરત માર્ગદર્શન';
      case 'Bengali':
        return 'প্রাথমিক চিকিৎসার জন্য তৎক্ষণাৎ নির্দেশনা';
      case 'Punjabi':
        return 'ਪਹਿਲੀ ਸਹਾਇਤਾ ਲਈ ਤੁਰੰਤ ਮਾਰਗਦਰਸ਼ਨ';
      case 'Odia':
        return 'ପ୍ରଥମ ସହାୟତା ପାଇଁ ତୁରନ୍ତ ମାର୍ଗଦର୍ଶନ';
      case 'Assamese':
        return 'প্ৰথম সাহায্যৰ বাবে তৎক্ষণাৎ পথনিৰ্দেশনা';
      case 'Manipuri':
        return 'প্ৰথম সহায়ৰ বাবে তৎক্ষণাৎ পথনিৰ্দেশনা';
      case 'Konkani':
        return 'प्राथमिक उपचारासाठी त्वरित मार्गदर्शन';
      case 'Sanskrit':
        return 'प्रथमोपचाराय तत्कालं मार्गदर्शनम्';
      case 'Urdu':
        return 'پہلی امداد کے لیے فوری رہنمائی';
      default:
        return 'Immediate guidance for first aid';
    }
  }
  
  // Get localized symptom checker message
  String get symptomCheckerMessage {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'लक्षणों के आधार पर स्वास्थ्य मूल्यांकन';
      case 'Telugu':
        return 'లక్షణాల ఆధారంగా ఆరోగ్య అంచనా';
      case 'Tamil':
        return 'அறிகுறிகளின் அடிப்படையில் சுகாதார மதிப்பீடு';
      case 'Kannada':
        return 'ಲಕ್ಷಣಗಳ ಆಧಾರದಲ್ಲಿ ಆರೋಗ್ಯ ಮೌಲ್ಯಮಾಪನ';
      case 'Malayalam':
        return 'ലക്ഷണങ്ങളുടെ അടിസ്ഥാനത്തിൽ ആരോഗ്യ വിലയിരുത്തൽ';
      case 'Marathi':
        return 'लक्षणांच्या आधारे आरोग्य मूल्यांकन';
      case 'Gujarati':
        return 'લક્ષણોના આધારે આરોગ્ય મૂલ્યાંકન';
      case 'Bengali':
        return 'লক্ষণের ভিত্তিতে স্বাস্থ্য মূল্যায়ন';
      case 'Punjabi':
        return 'ਲੱਛਣਾਂ ਦੇ ਆਧਾਰ ਤੇ ਸਿਹਤ ਮੁਲਾਂਕਣ';
      case 'Odia':
        return 'ଲକ୍ଷଣର ଆଧାରରେ ସ୍ୱାସ୍ଥ୍ୟ ମୂଲ୍ୟାଙ୍କନ';
      case 'Assamese':
        return 'লক্ষণৰ ভিত্তিত স্বাস্থ্য মূল্যায়ন';
      case 'Manipuri':
        return 'লক্ষণৰ ভিত্তিত স্বাস্থ্য মূল্যায়ন';
      case 'Konkani':
        return 'लक्षणांच्या आधारे आरोग्य मूल्यांकन';
      case 'Sanskrit':
        return 'लक्षणानां आधारेण आरोग्यमूल्याङ्कनम्';
      case 'Urdu':
        return 'علامات کی بنیاد پر صحت کی تشخیص';
      default:
        return 'Health assessment based on symptoms';
    }
  }
  
  // Get localized health directory message
  String get healthDirectoryMessage {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'पास के स्वास्थ्य सेवा केंद्र खोजें';
      case 'Telugu':
        return 'సమీప ఆరోగ్య సేవా కేంద్రాలను కనుగొనండి';
      case 'Tamil':
        return 'அருகிலுள்ள சுகாதார மையங்களைக் கண்டறியுங்கள்';
      case 'Kannada':
        return 'ಹತ್ತಿರದ ಆರೋಗ್ಯ ಸೇವಾ ಕೇಂದ್ರಗಳನ್ನು ಹುಡುಕಿ';
      case 'Malayalam':
        return 'അടുത്തുള്ള ആരോഗ്യ സേവാ കേന്ദ്രങ്ങൾ കണ്ടെത്തുക';
      case 'Marathi':
        return 'जवळचे आरोग्य सेवा केंद्रे शोधा';
      case 'Gujarati':
        return 'નજીકના આરોગ્ય સેવા કેન્દ્રો શોધો';
      case 'Bengali':
        return 'কাছাকাছি স্বাস্থ্য সেবা কেন্দ্র খুঁজুন';
      case 'Punjabi':
        return 'ਨੇੜੇ ਦੇ ਸਿਹਤ ਸੇਵਾ ਕੇਂਦਰ ਲੱਭੋ';
      case 'Odia':
        return 'ସମୀପସ୍ଥ ସ୍ୱାସ୍ଥ୍ୟ ସେବା କେନ୍ଦ୍ର ପାଇଁ ଖୋଜନ୍ତୁ';
      case 'Assamese':
        return 'ওচৰৰ স্বাস্থ্য সেৱা কেনਦ୍ର বিচাৰক';
      case 'Manipuri':
        return 'ওচৰৰ স্বাস্থ্য সেৱা কেনਦ୍ର বিচাৰক';
      case 'Konkani':
        return 'जवळचे आरोग्य सेवा केंद्रे शोधा';
      case 'Sanskrit':
        return 'समीपस्थानां आरोग्यसेवाकेन्द्राणां अन्वेषणम्';
      case 'Urdu':
        return 'قریب کے صحت کے مراکز تلاش کریں';
      default:
        return 'Find nearby health service centers';
    }
  }
  
  // Get localized teleconsultation message
  String get teleconsultationMessage {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'घर बैठे डॉक्टर से परामर्श';
      case 'Telugu':
        return 'ఇంట్లో కూర్చొని వైద్యుల సంప్రదింపు';
      case 'Tamil':
        return 'வீட்டில் அமர்ந்து மருத்துவர் ஆலோசனை';
      case 'Kannada':
        return 'ಮನೆಯಲ್ಲಿ ಕುಳಿತು ವೈದ್ಯರ ಸಲಹೆ';
      case 'Malayalam':
        return 'വീട്ടിൽ ഇരുന്ന് വൈദ്യന്റെ ഉപദേശം';
      case 'Marathi':
        return 'घरी बसून डॉक्टरांची सल्लामसलत';
      case 'Gujarati':
        return 'ઘરે બેસીને ડૉક્ટરની સલાહ';
      case 'Bengali':
        return 'বাড়িতে বসে ডাক্তারের পরামর্শ';
      case 'Punjabi':
        return 'ਘਰ ਵਿੱਚ ਬੈਠ ਕੇ ਡਾਕਟਰ ਦੀ ਸਲਾਹ';
      case 'Odia':
        return 'ଘରେ ବସି ଡାକ୍ତରଙ୍କ ପରାମର୍ଶ';
      case 'Assamese':
        return 'ঘৰতে বহি ডাক্তৰৰ পৰামৰ্শ';
      case 'Manipuri':
        return 'ইমসিংগী ইমখোইদা ডাক্তরগী লৌনিং';
      case 'Konkani':
        return 'घरी बसून डॉक्टरांची सल्लामसलत';
      case 'Sanskrit':
        return 'गृहे उपविश्य वैद्यस्य परामर्शः';
      case 'Urdu':
        return 'گھر بیٹھے ڈاکٹر سے مشورہ';
      default:
        return 'Consult doctors from home';
    }
  }
  
  // Get localized health education message
  String get healthEducationMessage {
    switch (_currentLanguage) {
      case 'Hindi':
        return 'स्वास्थ्य शिक्षा और जागरूकता';
      case 'Telugu':
        return 'ఆరోగ్య విద్య మరియు అవగాహన';
      case 'Tamil':
        return 'சுகாதார கல்வி மற்றும் விழிப்புணர்வு';
      case 'Kannada':
        return 'ಆರೋಗ್ಯ ಶಿಕ್ಷಣ ಮತ್ತು ಅರಿವು';
      case 'Malayalam':
        return 'ആരോഗ്യ വിദ്യാഭ്യാസവും അവബോധവും';
      case 'Marathi':
        return 'आरोग्य शिक्षण आणि जागरूकता';
      case 'Gujarati':
        return 'આરોગ્ય શિક્ષણ અને જાગૃતિ';
      case 'Bengali':
        return 'স্বাস্থ্য শিক্ষা এবং সচেতনতা';
      case 'Punjabi':
        return 'ਸਿਹਤ ਸਿੱਖਿਆ ਅਤੇ ਜਾਗਰੂਕਤਾ';
      case 'Odia':
        return 'ସ୍ୱାସ୍ଥ୍ୟ ଶିକ୍ଷା ଏବଂ ସଚେତନତା';
      case 'Assamese':
        return 'স্বাস্থ্য শিক্ষা আৰু সচেতনতা';
      case 'Manipuri':
        return 'স্বাস্থ্য শিক্ষা আৰু সচেতনতা';
      case 'Konkani':
        return 'आरोग्य शिक्षण आणि जागरूकता';
      case 'Sanskrit':
        return 'आरोग्यशिक्षा च जागरूकता च';
      case 'Urdu':
        return 'صحت کی تعلیم اور بیداری';
      default:
        return 'Health education and awareness';
    }
  }
} 