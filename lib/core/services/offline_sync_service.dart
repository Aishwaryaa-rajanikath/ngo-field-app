import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'api_service.dart';

class OfflineSyncService {
  static final OfflineSyncService _instance = OfflineSyncService._internal();
  factory OfflineSyncService() => _instance;
  OfflineSyncService._internal();

  final ApiService _apiService = ApiService();
  final Connectivity _connectivity = Connectivity();
  static const String _pendingDataKey = 'pending_sync_data';

  Future<void> initialize() async {
    _connectivity.onConnectivityChanged.listen((ConnectivityResult result) {
      if (result != ConnectivityResult.none) {
        _syncPendingData();
      }
    });
  }

  Future<bool> isOnline() async {
    final connectivityResult = await _connectivity.checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  Future<void> storeDataForSync(String endpoint, Map<String, dynamic> data, String method) async {
    final prefs = await SharedPreferences.getInstance();
    final existingData = prefs.getString(_pendingDataKey);
    
    List<Map<String, dynamic>> pendingData = [];
    if (existingData != null) {
      pendingData = List<Map<String, dynamic>>.from(json.decode(existingData));
    }

    pendingData.add({
      'endpoint': endpoint,
      'data': data,
      'method': method,
      'timestamp': DateTime.now().toIso8601String(),
    });

    await prefs.setString(_pendingDataKey, json.encode(pendingData));
  }

  Future<void> _syncPendingData() async {
    if (!await isOnline()) return;

    final prefs = await SharedPreferences.getInstance();
    final pendingDataString = prefs.getString(_pendingDataKey);
    
    if (pendingDataString == null) return;

    final List<Map<String, dynamic>> pendingData = 
        List<Map<String, dynamic>>.from(json.decode(pendingDataString));

    final List<Map<String, dynamic>> failedSyncs = [];

    for (final item in pendingData) {
      try {
        final String endpoint = item['endpoint'];
        final Map<String, dynamic> data = item['data'];
        final String method = item['method'];

        switch (method.toUpperCase()) {
          case 'POST':
            await _apiService.post(endpoint, data);
            break;
          case 'PUT':
            await _apiService.put(endpoint, data);
            break;
          case 'DELETE':
            await _apiService.delete(endpoint);
            break;
          default:
            throw Exception('Unsupported method: $method');
        }
      } catch (e) {
        // Keep failed syncs for retry
        failedSyncs.add(item);
      }
    }

    // Update pending data with only failed syncs
    if (failedSyncs.isEmpty) {
      await prefs.remove(_pendingDataKey);
    } else {
      await prefs.setString(_pendingDataKey, json.encode(failedSyncs));
    }
  }

  Future<Map<String, dynamic>> makeRequest(
    String endpoint,
    Map<String, dynamic> data,
    String method,
  ) async {
    if (await isOnline()) {
      try {
        switch (method.toUpperCase()) {
          case 'POST':
            return await _apiService.post(endpoint, data);
          case 'PUT':
            return await _apiService.put(endpoint, data);
          case 'DELETE':
            return await _apiService.delete(endpoint);
          case 'GET':
            return await _apiService.get(endpoint);
          default:
            throw Exception('Unsupported method: $method');
        }
      } catch (e) {
        // Store for offline sync if it's a write operation
        if (method.toUpperCase() != 'GET') {
          await storeDataForSync(endpoint, data, method);
        }
        rethrow;
      }
    } else {
      // Store for offline sync if it's a write operation
      if (method.toUpperCase() != 'GET') {
        await storeDataForSync(endpoint, data, method);
        return {'success': true, 'offline': true};
      } else {
        throw Exception('No internet connection');
      }
    }
  }

  Future<List<Map<String, dynamic>>> getPendingData() async {
    final prefs = await SharedPreferences.getInstance();
    final pendingDataString = prefs.getString(_pendingDataKey);
    
    if (pendingDataString == null) return [];
    
    return List<Map<String, dynamic>>.from(json.decode(pendingDataString));
  }

  Future<void> clearPendingData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_pendingDataKey);
  }
}