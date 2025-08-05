import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class HealthProvider extends ChangeNotifier {
  // final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  
  List<Map<String, dynamic>> _clinics = [];
  List<Map<String, dynamic>> _doctors = [];
  List<Map<String, dynamic>> _firstAidTips = [];
  List<Map<String, dynamic>> _healthEducation = [];
  List<Map<String, dynamic>> _symptoms = [];
  bool _isLoading = false;
  String? _errorMessage;
  
  List<Map<String, dynamic>> get clinics => _clinics;
  List<Map<String, dynamic>> get doctors => _doctors;
  List<Map<String, dynamic>> get firstAidTips => _firstAidTips;
  List<Map<String, dynamic>> get healthEducation => _healthEducation;
  List<Map<String, dynamic>> get symptoms => _symptoms;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  
  // Load clinics from Firestore or local storage
  Future<void> loadClinics() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Mock clinics data - Indian hospitals and clinics
      _clinics = [
        {
          'id': '1',
          'name': 'Apollo Hospitals - Hyderabad',
          'address': 'Jubilee Hills, Hyderabad, Telangana',
          'phone': '+91-40-71791010',
          'type': 'hospital',
          'rating': 4.8,
          'distance': 2.5,
          'isOpen': true,
          'specialties': ['Cardiology', 'Oncology', 'Neurology'],
          'state': 'Telangana',
          'city': 'Hyderabad',
        },
        {
          'id': '2',
          'name': 'KIMS Hospital - Secunderabad',
          'address': 'Secunderabad, Telangana',
          'phone': '+91-40-44885000',
          'type': 'hospital',
          'rating': 4.6,
          'distance': 5.1,
          'isOpen': true,
          'specialties': ['General Medicine', 'Surgery', 'Pediatrics'],
          'state': 'Telangana',
          'city': 'Hyderabad',
        },
        {
          'id': '3',
          'name': 'Care Hospital - Banjara Hills',
          'address': 'Banjara Hills, Hyderabad, Telangana',
          'phone': '+91-40-30418888',
          'type': 'hospital',
          'rating': 4.7,
          'distance': 3.2,
          'isOpen': true,
          'specialties': ['Cardiology', 'Orthopedics', 'Dermatology'],
          'state': 'Telangana',
          'city': 'Hyderabad',
        },
        {
          'id': '4',
          'name': 'KIMS Hospital - Visakhapatnam',
          'address': 'Visakhapatnam, Andhra Pradesh',
          'phone': '+91-891-2877101',
          'type': 'hospital',
          'rating': 4.5,
          'distance': 8.3,
          'isOpen': true,
          'specialties': ['General Medicine', 'Surgery', 'Gynecology'],
          'state': 'Andhra Pradesh',
          'city': 'Visakhapatnam',
        },
        {
          'id': '5',
          'name': 'Rainbow Children\'s Hospital - Banjara Hills',
          'address': 'Banjara Hills, Hyderabad, Telangana',
          'phone': '+91-40-45678901',
          'type': 'hospital',
          'rating': 4.9,
          'distance': 4.1,
          'isOpen': true,
          'specialties': ['Pediatrics', 'Neonatology', 'Pediatric Surgery'],
          'state': 'Telangana',
          'city': 'Hyderabad',
        },
        {
          'id': '6',
          'name': 'Fernandez Hospital - Hyderabad',
          'address': 'Hyderabad, Telangana',
          'phone': '+91-40-45678902',
          'type': 'hospital',
          'rating': 4.4,
          'distance': 6.2,
          'isOpen': true,
          'specialties': ['Gynecology', 'Obstetrics', 'Fertility'],
          'state': 'Telangana',
          'city': 'Hyderabad',
        },
        {
          'id': '7',
          'name': 'Yashoda Hospital - Secunderabad',
          'address': 'Secunderabad, Telangana',
          'phone': '+91-40-45678903',
          'type': 'hospital',
          'rating': 4.6,
          'distance': 7.8,
          'isOpen': true,
          'specialties': ['Oncology', 'Radiation Therapy', 'Surgery'],
          'state': 'Telangana',
          'city': 'Hyderabad',
        },
        {
          'id': '8',
          'name': 'Continental Hospital - Gachibowli',
          'address': 'Gachibowli, Hyderabad, Telangana',
          'phone': '+91-40-45678904',
          'type': 'hospital',
          'rating': 4.3,
          'distance': 9.5,
          'isOpen': true,
          'specialties': ['General Medicine', 'Emergency Medicine', 'Trauma'],
          'state': 'Telangana',
          'city': 'Hyderabad',
        },
        {
          'id': '9',
          'name': 'Krishna Institute of Medical Sciences - Karad',
          'address': 'Karad, Maharashtra',
          'phone': '+91-2164-241555',
          'type': 'hospital',
          'rating': 4.2,
          'distance': 12.1,
          'isOpen': true,
          'specialties': ['Medical Education', 'Research', 'General Medicine'],
          'state': 'Maharashtra',
          'city': 'Karad',
        },
        {
          'id': '10',
          'name': 'Manipal Hospital - Bangalore',
          'address': 'Bangalore, Karnataka',
          'phone': '+91-80-25024444',
          'type': 'hospital',
          'rating': 4.7,
          'distance': 15.3,
          'isOpen': true,
          'specialties': ['Cardiology', 'Neurology', 'Orthopedics'],
          'state': 'Karnataka',
          'city': 'Bangalore',
        },
      ];
      
      // Save to local storage for offline access
      await _saveToLocalStorage('clinics', _clinics);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      // If online loading fails, try local storage
      await _loadFromLocalStorage('clinics');
      _isLoading = false;
      _errorMessage = 'Loaded from offline storage';
      notifyListeners();
    }
  }
  
  // Load doctors from Firestore or local storage
  Future<void> loadDoctors() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Mock doctors data - Indian doctors
      _doctors = [
        {
          'id': '1',
          'name': 'Dr. Sarah Johnson',
          'specialty': 'General Medicine',
          'clinic': 'Apollo Hospitals - Hyderabad',
          'phone': '+91-40-71791010',
          'rating': 4.6,
          'experience': '15 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - General Medicine'],
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '2',
          'name': 'Dr. Rajesh Kumar',
          'specialty': 'Cardiology',
          'clinic': 'Care Hospital - Banjara Hills',
          'phone': '+91-40-30418888',
          'rating': 4.8,
          'experience': '20 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - Cardiology', 'DM - Cardiology'],
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '3',
          'name': 'Dr. Priya Sharma',
          'specialty': 'Pediatrics',
          'clinic': 'Rainbow Children\'s Hospital - Banjara Hills',
          'phone': '+91-40-45678901',
          'rating': 4.9,
          'experience': '12 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - Pediatrics'],
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '4',
          'name': 'Dr. Venkatesh Reddy',
          'specialty': 'Orthopedics',
          'clinic': 'KIMS Hospital - Secunderabad',
          'phone': '+91-40-44885000',
          'rating': 4.7,
          'experience': '18 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MS - Orthopedics'],
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '5',
          'name': 'Dr. Lakshmi Devi',
          'specialty': 'Gynecology',
          'clinic': 'Fernandez Hospital - Hyderabad',
          'phone': '+91-40-45678902',
          'rating': 4.5,
          'experience': '14 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MS - Gynecology'],
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '6',
          'name': 'Dr. Amit Patel',
          'specialty': 'Dermatology',
          'clinic': 'Care Hospital - Banjara Hills',
          'phone': '+91-40-30418888',
          'rating': 4.4,
          'experience': '10 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - Dermatology'],
          'languages': ['English', 'Hindi', 'Gujarati'],
        },
        {
          'id': '7',
          'name': 'Dr. Suresh Kumar',
          'specialty': 'Neurology',
          'clinic': 'Apollo Hospitals - Hyderabad',
          'phone': '+91-40-71791010',
          'rating': 4.8,
          'experience': '22 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - Neurology', 'DM - Neurology'],
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '8',
          'name': 'Dr. Meera Iyer',
          'specialty': 'Psychiatry',
          'clinic': 'KIMS Hospital - Secunderabad',
          'phone': '+91-40-44885000',
          'rating': 4.3,
          'experience': '16 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - Psychiatry'],
          'languages': ['English', 'Hindi', 'Tamil'],
        },
        {
          'id': '9',
          'name': 'Dr. Ramesh Babu',
          'specialty': 'Emergency Medicine',
          'clinic': 'Continental Hospital - Gachibowli',
          'phone': '+91-40-45678904',
          'rating': 4.6,
          'experience': '13 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - Emergency Medicine'],
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '10',
          'name': 'Dr. Anjali Desai',
          'specialty': 'Oncology',
          'clinic': 'Yashoda Hospital - Secunderabad',
          'phone': '+91-40-45678903',
          'rating': 4.7,
          'experience': '19 years',
          'isAvailable': true,
          'state': 'Telangana',
          'city': 'Hyderabad',
          'qualifications': ['MBBS', 'MD - Oncology'],
          'languages': ['English', 'Hindi', 'Marathi'],
        },
      ];
      
      await _saveToLocalStorage('doctors', _doctors);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      await _loadFromLocalStorage('doctors');
      _isLoading = false;
      _errorMessage = 'Loaded from offline storage';
      notifyListeners();
    }
  }
  
  // Load first aid tips
  Future<void> loadFirstAidTips() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Mock first aid tips data - Indian context
      _firstAidTips = [
        {
          'id': '1',
          'title': 'CPR for Adults',
          'category': 'emergency',
          'description': 'Step-by-step guide for performing CPR on adults',
          'steps': [
            'Check for responsiveness',
            'Call emergency services (102)',
            'Begin chest compressions',
            'Give rescue breaths',
          ],
          'image': 'assets/images/cpr.jpg',
          'emergencyNumber': '102',
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '2',
          'title': 'Treating Burns',
          'category': 'wounds',
          'description': 'How to treat different types of burns',
          'steps': [
            'Cool the burn with water',
            'Remove jewelry near the burn',
            'Cover with sterile bandage',
            'Seek medical attention if severe',
          ],
          'image': 'assets/images/burns.jpg',
          'emergencyNumber': '102',
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '3',
          'title': 'Choking Relief',
          'category': 'emergency',
          'description': 'Heimlich maneuver for choking victims',
          'steps': [
            'Stand behind the person',
            'Wrap arms around waist',
            'Make a fist above navel',
            'Give quick upward thrusts',
          ],
          'image': 'assets/images/choking.jpg',
          'emergencyNumber': '102',
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '4',
          'title': 'Snake Bite Treatment',
          'category': 'emergency',
          'description': 'First aid for snake bites in India',
          'steps': [
            'Keep the person calm and still',
            'Remove jewelry and tight clothing',
            'Immobilize the bitten limb',
            'Call emergency services immediately',
            'Do NOT cut, suck, or apply tourniquet',
          ],
          'image': 'assets/images/snake_bite.jpg',
          'emergencyNumber': '102',
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '5',
          'title': 'Heat Stroke Treatment',
          'category': 'emergency',
          'description': 'First aid for heat stroke in Indian climate',
          'steps': [
            'Move to a cool place',
            'Remove excess clothing',
            'Apply cool water or ice packs',
            'Fan the person',
            'Call emergency services',
          ],
          'image': 'assets/images/heat_stroke.jpg',
          'emergencyNumber': '102',
          'languages': ['English', 'Hindi', 'Telugu'],
        },
        {
          'id': '6',
          'title': 'Dengue Fever First Aid',
          'category': 'emergency',
          'description': 'First aid for dengue fever symptoms',
          'steps': [
            'Rest and stay hydrated',
            'Monitor temperature',
            'Take paracetamol (not aspirin)',
            'Seek medical attention for severe symptoms',
          ],
          'image': 'assets/images/dengue.jpg',
          'emergencyNumber': '102',
          'languages': ['English', 'Hindi', 'Telugu'],
        },
      ];
      
      await _saveToLocalStorage('first_aid_tips', _firstAidTips);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      await _loadFromLocalStorage('first_aid_tips');
      _isLoading = false;
      _errorMessage = 'Loaded from offline storage';
      notifyListeners();
    }
  }
  
  // Load health education content
  Future<void> loadHealthEducation() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Mock health education data
      _healthEducation = [
        {
          'id': '1',
          'title': 'Understanding Your Blood Pressure',
          'category': 'health',
          'description': 'Everything you need to know about blood pressure readings',
          'content': 'Blood pressure is measured in millimeters of mercury (mmHg). Normal blood pressure is typically 120/80 mmHg. High blood pressure (hypertension) is a major risk factor for heart disease, stroke, and kidney disease. Monitoring your blood pressure regularly is crucial for early detection and management of hypertension.',
          'image': 'assets/images/blood_pressure.jpg',
        },
        {
          'id': '2',
          'title': 'Importance of Vaccinations',
          'category': 'health',
          'description': 'Why getting vaccinated is essential for your health',
          'content': 'Vaccinations are one of the most effective ways to prevent infectious diseases. They work by stimulating your immune system to produce immunity against specific pathogens. This allows your body to fight off infections without getting sick, providing long-lasting protection.',
          'image': 'assets/images/vaccinations.jpg',
        },
        {
          'id': '3',
          'title': 'Healthy Eating Habits',
          'category': 'health',
          'description': 'Tips for maintaining a balanced diet',
          'content': 'A balanced diet is essential for good health. It includes a variety of foods from all food groups, including fruits, vegetables, whole grains, lean proteins, and healthy fats. Eating a variety of foods ensures you get all the necessary nutrients for optimal health.',
          'image': 'assets/images/healthy_eating.jpg',
        },
      ];
      
      await _saveToLocalStorage('health_education', _healthEducation);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      await _loadFromLocalStorage('health_education');
      _isLoading = false;
      _errorMessage = 'Loaded from offline storage';
      notifyListeners();
    }
  }
  
  // Load symptoms for AI symptom checker
  Future<void> loadSymptoms() async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Mock symptoms data
      _symptoms = [
        {
          'id': '1',
          'name': 'Fever',
          'description': 'A general term for an elevated body temperature.',
          'symptomGroup': 'Infectious',
        },
        {
          'id': '2',
          'name': 'Cough',
          'description': 'A sudden reflex that clears the airways.',
          'symptomGroup': 'Respiratory',
        },
        {
          'id': '3',
          'name': 'Headache',
          'description': 'A pain in any part of the head.',
          'symptomGroup': 'Neurological',
        },
        {
          'id': '4',
          'name': 'Chest Pain',
          'description': 'A pain in the chest, often related to the heart.',
          'symptomGroup': 'Cardiovascular',
        },
        {
          'id': '5',
          'name': 'Nausea',
          'description': 'A feeling of discomfort in the stomach.',
          'symptomGroup': 'Gastrointestinal',
        },
      ];
      
      await _saveToLocalStorage('symptoms', _symptoms);
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      await _loadFromLocalStorage('symptoms');
      _isLoading = false;
      _errorMessage = 'Loaded from offline storage';
      notifyListeners();
    }
  }
  
  // Search clinics by location or specialty
  List<Map<String, dynamic>> searchClinics(String query) {
    return _clinics.where((clinic) {
      final name = clinic['name']?.toString().toLowerCase() ?? '';
      final specialty = clinic['specialty']?.toString().toLowerCase() ?? '';
      final location = clinic['location']?.toString().toLowerCase() ?? '';
      final searchQuery = query.toLowerCase();
      
      return name.contains(searchQuery) || 
             specialty.contains(searchQuery) || 
             location.contains(searchQuery);
    }).toList();
  }
  
  // Search doctors by name or specialty
  List<Map<String, dynamic>> searchDoctors(String query) {
    return _doctors.where((doctor) {
      final name = doctor['name']?.toString().toLowerCase() ?? '';
      final specialty = doctor['specialty']?.toString().toLowerCase() ?? '';
      final searchQuery = query.toLowerCase();
      
      return name.contains(searchQuery) || specialty.contains(searchQuery);
    }).toList();
  }
  
  // Get first aid tip by category
  List<Map<String, dynamic>> getFirstAidByCategory(String category) {
    return _firstAidTips.where((tip) => 
      tip['category']?.toString().toLowerCase() == category.toLowerCase()
    ).toList();
  }
  
  // Get health education by category
  List<Map<String, dynamic>> getHealthEducationByCategory(String category) {
    return _healthEducation.where((education) => 
      education['category']?.toString().toLowerCase() == category.toLowerCase()
    ).toList();
  }
  
  // AI Symptom Checker (simplified version)
  Map<String, dynamic> analyzeSymptoms(List<String> selectedSymptoms) {
    // This is a simplified symptom analysis
    // In a real app, you would use a more sophisticated AI model
    
    final Map<String, dynamic> result = {
      'possibleConditions': [],
      'severity': 'low',
      'recommendation': 'Monitor symptoms and consult a doctor if they persist',
      'emergency': false,
    };
    
    // Simple symptom analysis logic
    if (selectedSymptoms.contains('chest pain') || 
        selectedSymptoms.contains('shortness of breath')) {
      result['severity'] = 'high';
      result['emergency'] = true;
      result['recommendation'] = 'Seek immediate medical attention';
      result['possibleConditions'] = ['Heart attack', 'Pulmonary embolism'];
    } else if (selectedSymptoms.contains('fever') && 
               selectedSymptoms.contains('cough')) {
      result['possibleConditions'] = ['Common cold', 'Flu', 'COVID-19'];
      result['recommendation'] = 'Rest, stay hydrated, and monitor symptoms';
    } else if (selectedSymptoms.contains('headache')) {
      result['possibleConditions'] = ['Tension headache', 'Migraine', 'Dehydration'];
      result['recommendation'] = 'Rest in a quiet, dark room and stay hydrated';
    }
    
    return result;
  }
  
  // Save teleconsultation appointment
  Future<bool> saveTeleconsultation(Map<String, dynamic> appointment) async {
    try {
      _isLoading = true;
      notifyListeners();
      
      // Mock saving to Firestore
      // await _firestore.collection('teleconsultations').add({
      //   ...appointment,
      //   'createdAt': FieldValue.serverTimestamp(),
      //   'status': 'pending',
      // });
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _errorMessage = 'Failed to save appointment';
      notifyListeners();
      return false;
    }
  }
  
  // Local storage helpers
  Future<void> _saveToLocalStorage(String key, List<Map<String, dynamic>> data) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, jsonEncode(data));
    } catch (e) {
      // Handle storage error
    }
  }
  
  Future<void> _loadFromLocalStorage(String key) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? data = prefs.getString(key);
      if (data != null) {
        final List<dynamic> decoded = jsonDecode(data);
        switch (key) {
          case 'clinics':
            _clinics = decoded.cast<Map<String, dynamic>>();
            break;
          case 'doctors':
            _doctors = decoded.cast<Map<String, dynamic>>();
            break;
          case 'first_aid_tips':
            _firstAidTips = decoded.cast<Map<String, dynamic>>();
            break;
          case 'health_education':
            _healthEducation = decoded.cast<Map<String, dynamic>>();
            break;
          case 'symptoms':
            _symptoms = decoded.cast<Map<String, dynamic>>();
            break;
        }
      }
    } catch (e) {
      // Handle loading error
    }
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
} 