import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:health_services_app/providers/health_provider.dart';
import 'package:health_services_app/providers/location_provider.dart';
import 'package:health_services_app/utils/constants.dart';

class HealthDirectoryScreen extends StatefulWidget {
  const HealthDirectoryScreen({super.key});

  @override
  State<HealthDirectoryScreen> createState() => _HealthDirectoryScreenState();
}

class _HealthDirectoryScreenState extends State<HealthDirectoryScreen> {
  String? _selectedCategory = 'All';
  final List<String> _categories = [
    'All',
    'Clinics',
    'Doctors',
    'Hospitals',
    'Pharmacies',
    'Ambulance',
  ];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final healthProvider = Provider.of<HealthProvider>(context, listen: false);
    final locationProvider = Provider.of<LocationProvider>(
      context,
      listen: false,
    );

    await Future.wait([
      healthProvider.loadClinics(),
      healthProvider.loadDoctors(),
      locationProvider.getCurrentLocation(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Directory'),
        actions: [
          IconButton(
            icon: const Icon(Icons.map),
            onPressed: () {
              // TODO: Navigate to map view
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Map view coming soon')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Category Filter
          Container(
            height: 60,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSizes.paddingMedium,
            ),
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

          // Services List
          Expanded(
            child: Consumer2<HealthProvider, LocationProvider>(
              builder: (context, healthProvider, locationProvider, child) {
                if (healthProvider.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (healthProvider.errorMessage != null) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Text(
                        healthProvider.errorMessage!,
                        style: TextStyle(color: Colors.red, fontSize: 16),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }

                List<Map<String, dynamic>> services = [];
                services.addAll(healthProvider.clinics);
                services.addAll(healthProvider.doctors);

                // Filter by category
                if (_selectedCategory != 'All') {
                  services = services.where((service) {
                    final type =
                        service['type']?.toString().toLowerCase() ?? '';
                    final category = _selectedCategory?.toLowerCase() ?? '';
                    return type.contains(category);
                  }).toList();
                }

                // Sort by distance if location is available
                if (locationProvider.currentPosition != null) {
                  services = locationProvider.sortByDistance(services);
                }

                if (services.isEmpty) {
                  return _buildEmptyState();
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(AppSizes.paddingMedium),
                  itemCount: services.length,
                  itemBuilder: (context, index) {
                    final service = services[index];
                    return _ServiceCard(
                      service: service,
                      locationProvider: locationProvider,
                    );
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
          Icon(Icons.location_off, size: 64, color: AppColors.textSecondary),
          const SizedBox(height: 16),
          Text(
            'No services found',
            style: AppTextStyles.heading3.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Try selecting a different category or check your location',
            style: AppTextStyles.body2,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final Map<String, dynamic> service;
  final LocationProvider locationProvider;

  const _ServiceCard({required this.service, required this.locationProvider});

  @override
  Widget build(BuildContext context) {
    final name = service['name'] ?? 'Unknown Service';
    final type = service['type'] ?? 'Health Service';
    final address = service['address'] ?? 'Address not available';
    final phone = service['phone'] ?? '';
    final rating = service['rating'] ?? 0.0;
    final isOpen = service['isOpen'] ?? true;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSizes.paddingMedium),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withOpacity(0.1),
          child: Icon(_getServiceIcon(type), color: AppColors.primary),
        ),
        title: Text(
          name,
          style: AppTextStyles.body1.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(type, style: AppTextStyles.caption),
            const SizedBox(height: 4),
            Text(
              address,
              style: AppTextStyles.body2,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (locationProvider.currentPosition != null) ...[
              const SizedBox(height: 4),
              FutureBuilder<String>(
                future: locationProvider.getDirectionsToService(service),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return Text(
                      snapshot.data!,
                      style: AppTextStyles.caption.copyWith(
                        color: AppColors.primary,
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ],
          ],
        ),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.star, size: 16, color: AppColors.warning),
                const SizedBox(width: 4),
                Text(rating.toString(), style: AppTextStyles.caption),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: isOpen ? AppColors.success : AppColors.error,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                isOpen ? 'Open' : 'Closed',
                style: AppTextStyles.caption.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        onTap: () {
          _showServiceDetails(context, service);
        },
      ),
    );
  }

  IconData _getServiceIcon(String type) {
    switch (type.toLowerCase()) {
      case 'clinic':
        return Icons.medical_services;
      case 'doctor':
        return Icons.person;
      case 'hospital':
        return Icons.local_hospital;
      case 'pharmacy':
        return Icons.local_pharmacy;
      case 'ambulance':
        return Icons.emergency;
      default:
        return Icons.medical_services;
    }
  }

  void _showServiceDetails(BuildContext context, Map<String, dynamic> service) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => Container(
        padding: const EdgeInsets.all(AppSizes.paddingLarge),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primary.withOpacity(0.1),
                  child: Icon(
                    _getServiceIcon(service['type'] ?? ''),
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        service['name'] ?? 'Unknown Service',
                        style: AppTextStyles.heading3,
                      ),
                      Text(
                        service['type'] ?? 'Health Service',
                        style: AppTextStyles.body2,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            _DetailRow(
              icon: Icons.location_on,
              title: 'Address',
              value: service['address'] ?? 'Not available',
            ),

            if (service['phone'] != null) ...[
              const SizedBox(height: 16),
              _DetailRow(
                icon: Icons.phone,
                title: 'Phone',
                value: service['phone'],
                onTap: () {
                  // TODO: Implement phone call
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Phone call feature coming soon'),
                    ),
                  );
                },
              ),
            ],

            if (service['email'] != null) ...[
              const SizedBox(height: 16),
              _DetailRow(
                icon: Icons.email,
                title: 'Email',
                value: service['email'],
                onTap: () {
                  // TODO: Implement email
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Email feature coming soon')),
                  );
                },
              ),
            ],

            if (service['hours'] != null) ...[
              const SizedBox(height: 16),
              _DetailRow(
                icon: Icons.schedule,
                title: 'Hours',
                value: service['hours'],
              ),
            ],

            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      // TODO: Navigate to directions
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Directions feature coming soon'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.directions),
                    label: const Text('Get Directions'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      // TODO: Book appointment
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Booking feature coming soon'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.calendar_today),
                    label: const Text('Book Appointment'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;

  const _DetailRow({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.caption),
                Text(value, style: AppTextStyles.body2),
              ],
            ),
          ),
          if (onTap != null)
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textSecondary,
            ),
        ],
      ),
    );
  }
}
