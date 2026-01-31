import 'package:flutter/foundation.dart';

class Staff {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String role;
  final bool isActive;

  Staff({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    required this.isActive,
  });
}

class StaffProvider with ChangeNotifier {
  List<Staff> _staffList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Staff> get staffList => _staffList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchStaff() async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _staffList = [
        Staff(
          id: '1',
          name: 'John Doe',
          email: 'john@ngo.com',
          phone: '+1234567890',
          role: 'Field Staff',
          isActive: true,
        ),
        Staff(
          id: '2',
          name: 'Jane Smith',
          email: 'jane@ngo.com',
          phone: '+1234567891',
          role: 'Field Staff',
          isActive: true,
        ),
        Staff(
          id: '3',
          name: 'Bob Johnson',
          email: 'bob@ngo.com',
          phone: '+1234567892',
          role: 'Supervisor',
          isActive: false,
        ),
      ];

      notifyListeners();
    } catch (e) {
      _setError('Failed to fetch staff: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> addStaff(Staff staff) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _staffList.add(staff);
      notifyListeners();
    } catch (e) {
      _setError('Failed to add staff: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateStaff(Staff updatedStaff) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      final index = _staffList.indexWhere((staff) => staff.id == updatedStaff.id);
      if (index != -1) {
        _staffList[index] = updatedStaff;
        notifyListeners();
      }
    } catch (e) {
      _setError('Failed to update staff: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deleteStaff(String staffId) async {
    _setLoading(true);
    _clearError();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      _staffList.removeWhere((staff) => staff.id == staffId);
      notifyListeners();
    } catch (e) {
      _setError('Failed to delete staff: ${e.toString()}');
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _errorMessage = error;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
  }
}