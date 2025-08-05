import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_services_app/providers/health_provider.dart';
import 'package:health_services_app/utils/constants.dart';

class SymptomCheckerScreen extends StatefulWidget {
  const SymptomCheckerScreen({super.key});

  @override
  State<SymptomCheckerScreen> createState() => _SymptomCheckerScreenState();
}

class _SymptomCheckerScreenState extends State<SymptomCheckerScreen> {
  final List<String> _selectedSymptoms = [];
  final List<String> _availableSymptoms = [
    'Fever',
    'Cough',
    'Headache',
    'Fatigue',
    'Nausea',
    'Dizziness',
    'Chest pain',
    'Shortness of breath',
    'Abdominal pain',
    'Joint pain',
    'Rash',
    'Sore throat',
    'Runny nose',
    'Loss of appetite',
    'Insomnia',
    'Anxiety',
    'Depression',
    'Back pain',
    'Muscle weakness',
    'Vision problems',
  ];

  @override
  void initState() {
    super.initState();
    _loadSymptoms();
  }

  Future<void> _loadSymptoms() async {
    final healthProvider = Provider.of<HealthProvider>(context, listen: false);
    await healthProvider.loadSymptoms();
  }

  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }
    });
  }

  void _analyzeSymptoms() {
    if (_selectedSymptoms.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one symptom'),
        ),
      );
      return;
    }

    final healthProvider = Provider.of<HealthProvider>(context, listen: false);
    final result = healthProvider.analyzeSymptoms(_selectedSymptoms);
    
    _showAnalysisResult(result);
  }

  void _showAnalysisResult(Map<String, dynamic> result) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(
              result['emergency'] ? Icons.emergency : Icons.psychology,
              color: result['emergency'] ? AppColors.error : AppColors.primary,
            ),
            const SizedBox(width: 8),
            Text('Symptom Analysis'),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingMedium),
              decoration: BoxDecoration(
                color: _getSeverityColor(result['severity']).withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                border: Border.all(color: _getSeverityColor(result['severity'])),
              ),
              child: Row(
                children: [
                  Icon(
                    _getSeverityIcon(result['severity']),
                    color: _getSeverityColor(result['severity']),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Severity: ${result['severity'].toString().toUpperCase()}',
                    style: AppTextStyles.body1.copyWith(
                      fontWeight: FontWeight.w600,
                      color: _getSeverityColor(result['severity']),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            if (result['possibleConditions'].isNotEmpty) ...[
              Text(
                'Possible Conditions:',
                style: AppTextStyles.body1.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              ...List.generate(
                result['possibleConditions'].length,
                (index) => Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.medical_services,
                        size: 16,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          result['possibleConditions'][index],
                          style: AppTextStyles.body2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            
            Text(
              'Recommendation:',
              style: AppTextStyles.body1.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              result['recommendation'],
              style: AppTextStyles.body2,
            ),
            
            if (result['emergency']) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(AppSizes.paddingMedium),
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                  border: Border.all(color: AppColors.error),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.emergency,
                      color: AppColors.error,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'This may be an emergency. Seek immediate medical attention.',
                        style: AppTextStyles.body2.copyWith(
                          color: AppColors.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          if (result['emergency'])
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                // TODO: Implement emergency call
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Emergency call feature coming soon'),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
              ),
              child: const Text('Call Emergency'),
            ),
        ],
      ),
    );
  }

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
        return AppColors.error;
      case 'medium':
        return AppColors.warning;
      case 'low':
        return AppColors.success;
      default:
        return AppColors.textSecondary;
    }
  }

  IconData _getSeverityIcon(String severity) {
    switch (severity.toLowerCase()) {
      case 'high':
        return Icons.emergency;
      case 'medium':
        return Icons.warning;
      case 'low':
        return Icons.check_circle;
      default:
        return Icons.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Symptom Checker'),
        actions: [
          IconButton(
            icon: const Icon(Icons.help),
            onPressed: () {
              _showHelpDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingLarge),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.psychology,
                      color: Colors.white,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'AI Symptom Checker',
                        style: AppTextStyles.heading2.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Select your symptoms to get AI-powered health insights',
                  style: AppTextStyles.body1.copyWith(
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
              ],
            ),
          ),
          
          // Selected Symptoms
          if (_selectedSymptoms.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.all(AppSizes.paddingMedium),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selected Symptoms (${_selectedSymptoms.length}):',
                    style: AppTextStyles.body1.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _selectedSymptoms.map((symptom) {
                      return Chip(
                        label: Text(symptom),
                        deleteIcon: const Icon(Icons.close, size: 18),
                        onDeleted: () => _toggleSymptom(symptom),
                        backgroundColor: AppColors.primary.withOpacity(0.1),
                        deleteIconColor: AppColors.primary,
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ],
          
          // Symptoms List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppSizes.paddingMedium),
              itemCount: _availableSymptoms.length,
              itemBuilder: (context, index) {
                final symptom = _availableSymptoms[index];
                final isSelected = _selectedSymptoms.contains(symptom);
                
                return Card(
                  margin: const EdgeInsets.only(bottom: AppSizes.paddingSmall),
                  child: ListTile(
                    leading: Icon(
                      isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                    ),
                    title: Text(
                      symptom,
                      style: AppTextStyles.body1.copyWith(
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                    onTap: () => _toggleSymptom(symptom),
                  ),
                );
              },
            ),
          ),
          
          // Analyze Button
          Container(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            child: ElevatedButton(
              onPressed: _selectedSymptoms.isNotEmpty ? _analyzeSymptoms : null,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: Text(
                'Analyze Symptoms (${_selectedSymptoms.length})',
                style: AppTextStyles.body1.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('How to use Symptom Checker'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('1. Select all symptoms that apply to you'),
            SizedBox(height: 8),
            Text('2. Tap "Analyze Symptoms" to get AI insights'),
            SizedBox(height: 8),
            Text('3. Review the analysis and recommendations'),
            SizedBox(height: 8),
            Text('4. Seek medical attention if recommended'),
            SizedBox(height: 16),
            Text(
              'Note: This is for informational purposes only and should not replace professional medical advice.',
              style: TextStyle(
                fontStyle: FontStyle.italic,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
} 