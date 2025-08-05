import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_services_app/providers/health_provider.dart';
import 'package:health_services_app/utils/constants.dart';

class FirstAidScreen extends StatefulWidget {
  const FirstAidScreen({super.key});

  @override
  State<FirstAidScreen> createState() => _FirstAidScreenState();
}

class _FirstAidScreenState extends State<FirstAidScreen> {
  String? _selectedCategory;
  final List<String> _categories = [
    'Emergency',
    'Injuries',
    'Burns',
    'Choking',
    'CPR',
    'Bleeding',
    'Fractures',
    'Poisoning',
  ];

  @override
  void initState() {
    super.initState();
    _loadFirstAidTips();
  }

  Future<void> _loadFirstAidTips() async {
    final healthProvider = Provider.of<HealthProvider>(context, listen: false);
    await healthProvider.loadFirstAidTips();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('First Aid'),
        actions: [
          IconButton(
            icon: const Icon(Icons.emergency),
            onPressed: () {
              _showEmergencyDialog();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Category Filter
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingMedium),
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              itemBuilder: (context, index) {
                final category = _categories[index];
                final isSelected = _selectedCategory == category;
                
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = selected ? category : null;
                      });
                    },
                    backgroundColor: AppColors.surface,
                    selectedColor: AppColors.primary.withOpacity(0.2),
                    checkmarkColor: AppColors.primary,
                  ),
                );
              },
            ),
          ),
          
          // First Aid Tips
          Expanded(
            child: Consumer<HealthProvider>(
              builder: (context, healthProvider, child) {
                if (healthProvider.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
                
                List<Map<String, dynamic>> tips = healthProvider.firstAidTips;
                
                if (_selectedCategory != null) {
                  tips = healthProvider.getFirstAidByCategory(_selectedCategory!);
                }
                
                if (tips.isEmpty) {
                  return _buildEmptyState();
                }
                
                return ListView.builder(
                  padding: const EdgeInsets.all(AppSizes.paddingMedium),
                  itemCount: tips.length,
                  itemBuilder: (context, index) {
                    final tip = tips[index];
                    return _FirstAidCard(tip: tip);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.medical_services,
            size: 64,
            color: AppColors.textSecondary,
          ),
          const SizedBox(height: 16),
          Text(
            'No first aid tips available',
            style: AppTextStyles.heading3.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try selecting a different category',
            style: AppTextStyles.body2,
          ),
        ],
      ),
    );
  }

  void _showEmergencyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Emergency Services'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('In case of emergency:'),
            SizedBox(height: 8),
            Text('• Call emergency services immediately'),
            Text('• Stay calm and follow instructions'),
            Text('• Provide clear location details'),
            Text('• Do not move seriously injured persons'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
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
            child: const Text('Call Emergency'),
          ),
        ],
      ),
    );
  }
}

class _FirstAidCard extends StatelessWidget {
  final Map<String, dynamic> tip;

  const _FirstAidCard({required this.tip});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingMedium),
      child: ExpansionTile(
        leading: Icon(
          _getCategoryIcon(tip['category'] ?? ''),
          color: AppColors.primary,
        ),
        title: Text(
          tip['title'] ?? 'First Aid Tip',
          style: AppTextStyles.body1.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          tip['category'] ?? 'General',
          style: AppTextStyles.caption,
        ),
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSizes.paddingMedium),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (tip['description'] != null) ...[
                  Text(
                    'Description:',
                    style: AppTextStyles.body1.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tip['description'],
                    style: AppTextStyles.body2,
                  ),
                  const SizedBox(height: 16),
                ],
                
                if (tip['steps'] != null) ...[
                  Text(
                    'Steps:',
                    style: AppTextStyles.body1.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...List.generate(
                    (tip['steps'] as List).length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${index + 1}. ',
                            style: AppTextStyles.body2.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              tip['steps'][index],
                              style: AppTextStyles.body2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                
                if (tip['warning'] != null) ...[
                  Container(
                    padding: const EdgeInsets.all(AppSizes.paddingMedium),
                    decoration: BoxDecoration(
                      color: AppColors.warning.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
                      border: Border.all(color: AppColors.warning),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.warning,
                          color: AppColors.warning,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            tip['warning'],
                            style: AppTextStyles.body2.copyWith(
                              color: AppColors.warning,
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
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'emergency':
        return Icons.emergency;
      case 'injuries':
        return Icons.healing;
      case 'burns':
        return Icons.local_fire_department;
      case 'choking':
        return Icons.air;
      case 'cpr':
        return Icons.favorite;
      case 'bleeding':
        return Icons.bloodtype;
      case 'fractures':
        return Icons.accessibility;
      case 'poisoning':
        return Icons.warning;
      default:
        return Icons.medical_services;
    }
  }
} 