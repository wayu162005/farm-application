import 'package:flutter/material.dart';

class DashboardStatsProvider extends ChangeNotifier {
  int totalUsers = 0;
  int totalFarms = 0;
  int totalLivestock = 0;
  int totalStaff = 0;
  bool isLoading = true;
  bool hasError = false;

  DashboardStatsProvider() {
    fetchStats();
  }

  Future<void> fetchStats() async {
    try {
      isLoading = true;
      hasError = false;
      notifyListeners();

      // TODO: Replace with real API/database calls
      await Future.delayed(const Duration(seconds: 1));
      totalUsers = 156;
      totalFarms = 42;
      totalLivestock = 1234;
      totalStaff = 8;

      isLoading = false;
      notifyListeners();
    } catch (e) {
      hasError = true;
      isLoading = false;
      notifyListeners();
    }
  }
}
