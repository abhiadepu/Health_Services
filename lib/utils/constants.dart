import 'package:flutter/material.dart';

// App Colors
class AppColors {
  static const Color primary = Color(0xFF1976D2); // Indian Blue
  static const Color secondary = Color(0xFF42A5F5);
  static const Color accent = Color(0xFFFF6B35); // Indian Orange
  static const Color background = Color(0xFFF5F5F5);
  static const Color surface = Colors.white;
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color divider = Color(0xFFE0E0E0);
}

// App Sizes
class AppSizes {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
}

// App Text Styles
class AppTextStyles {
  static const TextStyle heading1 = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading2 = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle heading3 = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle body1 = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
  );
  
  static const TextStyle body2 = TextStyle(
    fontSize: 14,
    color: AppColors.textSecondary,
  );
  
  static const TextStyle caption = TextStyle(
    fontSize: 12,
    color: AppColors.textSecondary,
  );
}

// App Strings
class AppStrings {
  static const String appName = 'आरोग्य सेवा'; // Health Services in Hindi
  static const String appNameTelugu = 'ఆరోగ్య సేవలు'; // Health Services in Telugu
  static const String appNameEnglish = 'Health Services';
  
  // Common Actions
  static const String login = 'Login';
  static const String register = 'Register';
  static const String logout = 'Logout';
  static const String submit = 'Submit';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String edit = 'Edit';
  static const String delete = 'Delete';
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String sort = 'Sort';
  static const String refresh = 'Refresh';
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String success = 'Success';
  static const String warning = 'Warning';
  static const String info = 'Information';
  
  // Auth
  static const String email = 'Email';
  static const String password = 'Password';
  static const String confirmPassword = 'Confirm Password';
  static const String forgotPassword = 'Forgot Password?';
  
  // Navigation
  static const String home = 'Home';
  static const String profile = 'Profile';
  static const String settings = 'Settings';
  static const String help = 'Help';
  static const String about = 'About';
  
  // Health Services
  static const String firstAid = 'First Aid';
  static const String symptomChecker = 'Symptom Checker';
  static const String healthDirectory = 'Health Directory';
  static const String teleconsultation = 'Teleconsultation';
  static const String healthEducation = 'Health Education';
  static const String emergency = 'Emergency';
  static const String appointments = 'Appointments';
  static const String medicalHistory = 'Medical History';
  static const String prescriptions = 'Prescriptions';
  static const String labReports = 'Lab Reports';
  
  // Indian States (Focus on Telugu States)
  static const List<String> indianStates = [
    'Andhra Pradesh',
    'Telangana',
    'Karnataka',
    'Tamil Nadu',
    'Kerala',
    'Maharashtra',
    'Gujarat',
    'Rajasthan',
    'Madhya Pradesh',
    'Uttar Pradesh',
    'Bihar',
    'West Bengal',
    'Odisha',
    'Jharkhand',
    'Chhattisgarh',
    'Himachal Pradesh',
    'Uttarakhand',
    'Punjab',
    'Haryana',
    'Delhi',
    'Jammu & Kashmir',
    'Ladakh',
    'Goa',
    'Assam',
    'Arunachal Pradesh',
    'Manipur',
    'Meghalaya',
    'Mizoram',
    'Nagaland',
    'Tripura',
    'Sikkim',
    'Andaman & Nicobar Islands',
    'Chandigarh',
    'Dadra & Nagar Haveli',
    'Daman & Diu',
    'Lakshadweep',
    'Puducherry',
  ];
  
  // Telugu Cities
  static const List<String> teluguCities = [
    'Hyderabad',
    'Visakhapatnam',
    'Vijayawada',
    'Guntur',
    'Warangal',
    'Nellore',
    'Kurnool',
    'Kadapa',
    'Anantapur',
    'Kakinada',
    'Rajahmundry',
    'Tirupati',
    'Ongole',
    'Eluru',
    'Nizamabad',
    'Karimnagar',
    'Khammam',
    'Adilabad',
    'Nalgonda',
    'Mahbubnagar',
    'Medak',
    'Rangareddy',
    'Srikakulam',
    'Vizianagaram',
    'Prakasam',
    'Chittoor',
    'YSR Kadapa',
    'Krishna',
    'Guntur',
    'Prakasam',
    'West Godavari',
    'East Godavari',
  ];
  
  // Indian Languages
  static const List<String> indianLanguages = [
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
  
  // Emergency Numbers (India)
  static const Map<String, String> emergencyNumbers = {
    'Police': '100',
    'Ambulance': '102',
    'Fire': '101',
    'Women Helpline': '1091',
    'Child Helpline': '1098',
    'Senior Citizen Helpline': '14567',
    'COVID-19 Helpline': '1075',
    'Mental Health Helpline': '1800-599-0019',
  };
}

// Indian Medical Specialties
class IndianMedicalSpecialties {
  static const List<String> specialties = [
    'General Medicine',
    'Cardiology',
    'Dermatology',
    'Pediatrics',
    'Gynecology',
    'Orthopedics',
    'Psychiatry',
    'Neurology',
    'Oncology',
    'Emergency Medicine',
    'Ayurveda',
    'Homeopathy',
    'Unani',
    'Siddha',
    'Yoga Therapy',
    'Physiotherapy',
    'Dental Care',
    'Eye Care',
    'ENT',
    'Urology',
    'Gastroenterology',
    'Endocrinology',
    'Rheumatology',
    'Pulmonology',
    'Nephrology',
    'Hematology',
    'Oncology',
    'Radiation Oncology',
    'Nuclear Medicine',
    'Pathology',
    'Radiology',
    'Anesthesiology',
    'Surgery',
    'Plastic Surgery',
    'Vascular Surgery',
    'Neurosurgery',
    'Cardiothoracic Surgery',
    'Pediatric Surgery',
    'Urological Surgery',
    'Gynecological Surgery',
    'Orthopedic Surgery',
    'Ophthalmic Surgery',
    'ENT Surgery',
    'Dental Surgery',
    'Maxillofacial Surgery',
    'Reconstructive Surgery',
    'Microsurgery',
    'Laparoscopic Surgery',
    'Robotic Surgery',
    'Minimally Invasive Surgery',
  ];
}

// Indian Health Issues
class IndianHealthIssues {
  static const List<String> commonIssues = [
    'Diabetes',
    'Hypertension',
    'Heart Disease',
    'Respiratory Problems',
    'Malaria',
    'Dengue',
    'Chikungunya',
    'Tuberculosis',
    'COVID-19',
    'Dengue Fever',
    'Typhoid',
    'Jaundice',
    'Gastroenteritis',
    'Dysentery',
    'Cholera',
    'Measles',
    'Chicken Pox',
    'Mumps',
    'Rubella',
    'Polio',
    'Hepatitis',
    'HIV/AIDS',
    'Cancer',
    'Arthritis',
    'Osteoporosis',
    'Asthma',
    'Bronchitis',
    'Pneumonia',
    'Sinusitis',
    'Migraine',
    'Epilepsy',
    'Depression',
    'Anxiety',
    'Schizophrenia',
    'Bipolar Disorder',
    'Eating Disorders',
    'Substance Abuse',
    'Alcoholism',
    'Tobacco Addiction',
    'Drug Addiction',
    'Obesity',
    'Malnutrition',
    'Anemia',
    'Vitamin Deficiencies',
    'Iodine Deficiency',
    'Iron Deficiency',
    'Calcium Deficiency',
    'Protein Deficiency',
    'Folate Deficiency',
    'B12 Deficiency',
    'D Vitamin Deficiency',
    'C Vitamin Deficiency',
    'A Vitamin Deficiency',
    'K Vitamin Deficiency',
    'E Vitamin Deficiency',
  ];
}

// Indian Traditional Medicine
class IndianTraditionalMedicine {
  static const List<String> ayurvedicTreatments = [
    'Panchakarma',
    'Abhyanga',
    'Shirodhara',
    'Nasya',
    'Basti',
    'Virechana',
    'Vamana',
    'Raktamokshana',
    'Swedana',
    'Udvartana',
    'Pizhichil',
    'Njavarakizhi',
    'Shirovasti',
    'Kati Vasti',
    'Greeva Vasti',
    'Janu Vasti',
    'Karna Purna',
    'Netra Tarpana',
    'Mukha Lepa',
    'Shiro Lepa',
    'Anga Lepa',
    'Upanaha',
    'Pinda Sweda',
    'Patra Pinda Sweda',
    'Shashtika Shali Pinda Sweda',
    'Jambira Pinda Sweda',
    'Narikel Pinda Sweda',
    'Valuka Sweda',
    'Pariseka',
    'Avagaha Sweda',
    'Jentaka Sweda',
    'Kuti Sweda',
    'Bhu Sweda',
    'Karshu Sweda',
    'Kumbhika Sweda',
    'Holaka Sweda',
    'Kaya Seka',
    'Sarvanga Dhara',
    'Ekanga Dhara',
    'Pizhichil',
    'Njavarakizhi',
    'Shirovasti',
    'Kati Vasti',
    'Greeva Vasti',
    'Janu Vasti',
    'Karna Purna',
    'Netra Tarpana',
    'Mukha Lepa',
    'Shiro Lepa',
    'Anga Lepa',
    'Upanaha',
    'Pinda Sweda',
    'Patra Pinda Sweda',
    'Shashtika Shali Pinda Sweda',
    'Jambira Pinda Sweda',
    'Narikel Pinda Sweda',
    'Valuka Sweda',
    'Pariseka',
    'Avagaha Sweda',
    'Jentaka Sweda',
    'Kuti Sweda',
    'Bhu Sweda',
    'Karshu Sweda',
    'Kumbhika Sweda',
    'Holaka Sweda',
    'Kaya Seka',
    'Sarvanga Dhara',
    'Ekanga Dhara',
  ];
  
  static const List<String> homeopathicRemedies = [
    'Aconite',
    'Arnica',
    'Belladonna',
    'Bryonia',
    'Calcarea Carbonica',
    'Chamomilla',
    'Cocculus',
    'Colocynthis',
    'Gelsemium',
    'Hepar Sulphuris',
    'Ignatia',
    'Lachesis',
    'Lycopodium',
    'Mercurius',
    'Natrum Muriaticum',
    'Nux Vomica',
    'Phosphorus',
    'Pulsatilla',
    'Rhus Toxicodendron',
    'Sepia',
    'Silicea',
    'Sulphur',
    'Thuja',
    'Veratrum Album',
  ];
  
  static const List<String> unaniTreatments = [
    'Ilaj bil Tadbeer',
    'Ilaj bil Ghiza',
    'Ilaj bil Dawa',
    'Ilaj bil Yad',
    'Hijama',
    'Fasd',
    'Taleeq',
    'Idrar',
    'Tareeq',
    'Qai',
    'Ishal',
    'Tanqiya',
    'Tahleel',
    'Tadbeer',
    'Tadreeq',
    'Tadween',
    'Tadbeer',
    'Tadreeq',
    'Tadween',
    'Tadbeer',
    'Tadreeq',
    'Tadween',
    'Tadbeer',
    'Tadreeq',
    'Tadween',
  ];
  
  static const List<String> siddhaTreatments = [
    'Varmam',
    'Thokkanam',
    'Kattu',
    'Ottradam',
    'Pugai',
    'Kattu',
    'Ottradam',
    'Pugai',
    'Kattu',
    'Ottradam',
    'Pugai',
    'Kattu',
    'Ottradam',
    'Pugai',
    'Kattu',
    'Ottradam',
    'Pugai',
    'Kattu',
    'Ottradam',
    'Pugai',
    'Kattu',
    'Ottradam',
    'Pugai',
    'Kattu',
    'Ottradam',
    'Pugai',
  ];
}

// Indian Health Tips
class IndianHealthTips {
  static const List<Map<String, String>> traditionalTips = [
    {
      'title': 'Drink Warm Water with Honey',
      'description': 'Start your day with warm water and honey for better digestion',
      'language': 'English',
    },
    {
      'title': 'तुलसी का पानी पीएं',
      'description': 'तुलसी के पत्तों को पानी में उबालकर पीने से सर्दी-खांसी में आराम मिलता है',
      'language': 'Hindi',
    },
    {
      'title': 'తులసి నీరు తాగండి',
      'description': 'తులసి ఆకులను నీటిలో ఉడకబెట్టి తాగితే జలుబు, దగ్గుకు ఉపశమనం వస్తుంది',
      'language': 'Telugu',
    },
    {
      'title': 'கருப்பட்டி சாப்பிடுங்கள்',
      'description': 'கருப்பட்டி சாப்பிடுவது இரத்த சோகையை குணப்படுத்தும்',
      'language': 'Tamil',
    },
    {
      'title': 'ಜೇನುತುಪ್ಪ ಸೇವಿಸಿ',
      'description': 'ಜೇನುತುಪ್ಪ ಸೇವಿಸುವುದರಿಂದ ಸುತ್ತಲಿನ ರೋಗಗಳಿಂದ ರಕ್ಷಣೆ ದೊರೆಯುತ್ತದೆ',
      'language': 'Kannada',
    },
    {
      'title': 'അരിശോട്ട് കഴിക്കുക',
      'description': 'അരിശോട്ട് കഴിക്കുന്നത് രക്തത്തിലെ ഹീമോഗ്ലോബിൻ വർദ്ധിപ്പിക്കും',
      'language': 'Malayalam',
    },
  ];
} 