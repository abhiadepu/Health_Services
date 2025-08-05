import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';

class LocationProvider extends ChangeNotifier {
  Position? _currentPosition;
  String? _currentAddress;
  bool _isLoading = false;
  String? _errorMessage;
  bool _hasLocationPermission = false;
  
  Position? get currentPosition => _currentPosition;
  String? get currentAddress => _currentAddress;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasLocationPermission => _hasLocationPermission;
  
  Future<void> getCurrentLocation() async {
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _errorMessage = 'Location services are disabled';
        _isLoading = false;
        notifyListeners();
        return;
      }
      
      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _errorMessage = 'Location permissions are denied';
          _isLoading = false;
          notifyListeners();
          return;
        }
      }
      
      if (permission == LocationPermission.deniedForever) {
        _errorMessage = 'Location permissions are permanently denied';
        _isLoading = false;
        notifyListeners();
        return;
      }
      
      // Get current position
      _currentPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      
      // Get address from coordinates
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          _currentPosition!.latitude,
          _currentPosition!.longitude,
        );
        
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];
          _currentAddress = '${place.street}, ${place.locality}, ${place.administrativeArea}';
        }
      } catch (e) {
        _currentAddress = 'Location found';
      }
      
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Failed to get location: $e';
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Calculate distance between two points
  double calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    return Geolocator.distanceBetween(lat1, lon1, lat2, lon2);
  }
  
  // Get nearby services within a radius
  List<Map<String, dynamic>> getNearbyServices(
    List<Map<String, dynamic>> services,
    double radiusInMeters,
  ) {
    if (_currentPosition == null) return [];
    
    return services.where((service) {
      final serviceLat = service['latitude'] as double?;
      final serviceLon = service['longitude'] as double?;
      
      if (serviceLat == null || serviceLon == null) return false;
      
      final distance = calculateDistance(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        serviceLat,
        serviceLon,
      );
      
      return distance <= radiusInMeters;
    }).toList();
  }
  
  // Sort services by distance
  List<Map<String, dynamic>> sortByDistance(List<Map<String, dynamic>> services) {
    if (_currentPosition == null) return services;
    
    services.sort((a, b) {
      final aLat = a['latitude'] as double?;
      final aLon = a['longitude'] as double?;
      final bLat = b['latitude'] as double?;
      final bLon = b['longitude'] as double?;
      
      if (aLat == null || aLon == null) return 1;
      if (bLat == null || bLon == null) return -1;
      
      final distanceA = calculateDistance(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        aLat,
        aLon,
      );
      
      final distanceB = calculateDistance(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        bLat,
        bLon,
      );
      
      return distanceA.compareTo(distanceB);
    });
    
    return services;
  }
  
  // Get Google Maps camera position
  CameraPosition getCameraPosition() {
    if (_currentPosition != null) {
      return CameraPosition(
        target: LatLng(_currentPosition!.latitude, _currentPosition!.longitude),
        zoom: 15.0,
      );
    }
    
    // Default position (can be set to a default location)
    return const CameraPosition(
      target: LatLng(20.5937, 78.9629), // Default to India center
      zoom: 5.0,
    );
  }
  
  // Create markers for services
  Set<Marker> createServiceMarkers(List<Map<String, dynamic>> services) {
    final Set<Marker> markers = {};
    
    for (int i = 0; i < services.length; i++) {
      final service = services[i];
      final lat = service['latitude'] as double?;
      final lon = service['longitude'] as double?;
      final name = service['name'] as String?;
      final type = service['type'] as String?;
      
      if (lat != null && lon != null && name != null) {
        markers.add(
          Marker(
            markerId: MarkerId('service_$i'),
            position: LatLng(lat, lon),
            infoWindow: InfoWindow(
              title: name,
              snippet: type ?? 'Health Service',
            ),
          ),
        );
      }
    }
    
    return markers;
  }
  
  // Get directions to a service
  Future<String> getDirectionsToService(Map<String, dynamic> service) async {
    try {
      if (_currentPosition == null) {
        return 'Current location not available';
      }
      
      final serviceLat = service['latitude'] as double?;
      final serviceLon = service['longitude'] as double?;
      final serviceName = service['name'] as String?;
      
      if (serviceLat == null || serviceLon == null) {
        return 'Service location not available';
      }
      
      final distance = calculateDistance(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        serviceLat,
        serviceLon,
      );
      
      final distanceKm = (distance / 1000).toStringAsFixed(1);
      
      return 'Distance to $serviceName: $distanceKm km';
    } catch (e) {
      return 'Unable to calculate distance';
    }
  }
  
  // Check if location is in a rural area (simplified logic)
  bool isRuralArea() {
    // This is a simplified check
    // In a real app, you would use more sophisticated logic
    if (_currentAddress != null) {
      final address = _currentAddress!.toLowerCase();
      return address.contains('village') || 
             address.contains('rural') || 
             address.contains('farm');
    }
    return false;
  }
  
  // Get emergency services nearby
  List<Map<String, dynamic>> getEmergencyServices(
    List<Map<String, dynamic>> allServices,
  ) {
    return allServices.where((service) {
      final type = service['type']?.toString().toLowerCase() ?? '';
      return type.contains('emergency') || 
             type.contains('ambulance') || 
             type.contains('hospital');
    }).toList();
  }
  
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
  
  void resetLocation() {
    _currentPosition = null;
    _currentAddress = null;
    notifyListeners();
  }

  void clearLocation() {
    _currentPosition = null;
    _currentAddress = null;
    _errorMessage = null;
    notifyListeners();
  }
} 