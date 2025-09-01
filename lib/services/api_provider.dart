import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vms_new/models/staff_model.dart';
import 'package:vms_new/models/visitor.dart';
import '../models/dashboard_summary.dart';
import '../models/login_response_model.dart';
import '../models/officer_dashboard_model.dart';
import '../models/reception_visitors_model.dart' as reception;
import '../models/user_model.dart';
import '../models/visit_log_model.dart';
import '../models/visitor_model.dart';
import 'api_endpoints.dart';

class ApiProvider {
  static final List<Map<String, dynamic>> _mockUsers = [
    {
      "id": "1",
      "email": "admin@vms.com",
      "password": "admin123",
      "role": "Admin",
      "token": "token_admin_123"
    },
    {
      "id": "2",
      "email": "officer@vms.com",
      "password": "officer123",
      "role": "Officer",
      "token": "token_officer_456"
    },
    {
      "id": "3",
      "email": "reception@vms.com",
      "password": "reception123",
      "role": "Receptionist",
      "token": "token_reception_789"
    },
  ];

  // Future<UserModel?> login(String email, String password, String role) async {
  //   await Future.delayed(const Duration(seconds: 1)); // simulate API delay
  //   final user = _mockUsers.firstWhere(
  //     (u) =>
  //         u['email'] == email && u['password'] == password && u['role'] == role,
  //     orElse: () => {},
  //   );

  //   if (user.isNotEmpty) {
  //     return UserModel.fromJson(user);
  //   }
  //   return null;
  // }

  static int _tokenCounter = 100;
  static final List<VisitorModel> _visitors = [];

  static final List<String> reasons = [
    "Meeting",
    "Delivery",
    "Interview",
    "Service",
    "Other"
  ];

  Future<VisitorModel> createVisitor({
    required String name,
    required String mobile,
    required String category,
    required String reason,
    required String photoPath,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));
    final token = _tokenCounter++;
    final visitor = VisitorModel(
      id: Random().nextInt(10000).toString(),
      name: name,
      mobile: mobile,
      category: category,
      reason: reason,
      photoPath: photoPath,
      token: token,
    );
    _visitors.add(visitor);
    return visitor;
  }

  static final List<Map<String, dynamic>> _visitorResponses = [];

  /// Respond to a visitor with accept/reject + custom message
  static Future<Map<String, dynamic>> respondToVisitor(
    String token,
    bool accepted,
    String message,
  ) async {
    await Future.delayed(
        const Duration(milliseconds: 500)); // simulate network delay

    final response = {
      "token": token,
      "accepted": accepted,
      "message": message,
      "timestamp": DateTime.now().toIso8601String(),
    };

    _visitorResponses.add(response);

    // Log a mock SMS notification
    print(
        "📩 Mock SMS to visitor with token [$token]: ${accepted ? 'Accepted ✅' : 'Rejected ❌'} - Message: $message");

    return response;
  }

  static Future<Map<String, dynamic>> triggerQueueDelay({
    required String criteria,
    required int delayMinutes,
    required String message,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    // TokenService.applyDelay(criteria, delayMinutes, message);

    print("📩 Mock SMS: Queue delayed by $delayMinutes minutes - $message");

    return {"status": "success", "delayMinutes": delayMinutes};
  }

  static Future<List<VisitLogModel>> getVisitLogs() async {
    await Future.delayed(Duration(milliseconds: 500));
    return List.generate(30, (i) {
      return VisitLogModel(
        id: "$i",
        photoUrl: "https://i.pravatar.cc/150?img=$i",
        name: "Visitor $i",
        mobile: "98765432$i",
        officer: i % 2 == 0 ? "Officer A" : "Officer B",
        reason: "Meeting Purpose $i",
        token: "T-${100 + i}",
        checkInTime: DateTime.now().subtract(Duration(minutes: i * 15)),
        checkoutTime: i % 3 == 0
            ? DateTime.now().subtract(Duration(minutes: i * 10))
            : null,
        status: i % 3 == 0 ? "completed" : "inProgress",
      );
    });
  }

  static void sendSmsReceipt(String id) {
    print("Mock SMS: Sending receipt for visitor log $id");
  }

  static Future<Map<String, dynamic>> getReportsData() async {
    await Future.delayed(const Duration(seconds: 1));
    return {
      "today": 12,
      "week": 75,
      "month": 240,
      "vip": 5,
      "categories": {"Guest": 50, "Vendor": 30, "Delivery": 20},
      "hourly": {9: 2, 10: 5, 11: 3, 12: 7, 13: 4, 14: 6},
    };
  }

//newly apis added
  Future<LoginResponseModel?> login({
    required String login,
    required String password,
    required String role,
  }) async {
    final url = Uri.parse(ApiEndpoints.login);

    final body = jsonEncode({
      "login": login,
      "password": password,
      "role": role,
    });

    final headers = {
      "Content-Type": "application/json",
      // "Accept": "application/json",
    };

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return LoginResponseModel.fromJson(data);
      } else {
        final errorData = jsonDecode(response.body);
        print("Login failed: ${errorData['message']}");
        return null;
      }
    } catch (e) {
      print("Network error: $e");
      return null;
    }
  }

  Future<bool> logout() async {
    final url = Uri.parse(ApiEndpoints.logout);
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? ''; // fetch saved token
    final headers = {
      "Content-Type": "application/json",
      "Authorization": "Bearer $token", // assuming your API uses Bearer tokens
    };

    try {
      final response = await http.post(url, headers: headers);

      if (response.statusCode == 200) {
        await prefs.remove('token');
        print("Logout successful");
        return true;
      } else {
        final errorData = jsonDecode(response.body);
        print("Logout failed: ${errorData['message']}");
        return false;
      }
    } catch (e) {
      print("Network error during logout: $e");
      return false;
    }
  }

  Future<List<VisitorModel>> getTodaysVisitors() async {
    final url =
        Uri.parse(ApiEndpoints.todaysVisitors); // replace with your endpoint
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? ''; // fetch saved token
    final response = await http.get(url, headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token', // if needed
    });

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);
      final List visitorsJson = jsonData['data'];
      debugPrint('visitorsJson: $visitorsJson');
      return visitorsJson
          .map((visitorJson) => VisitorModel.fromJson(visitorJson))
          .toList();
    } else {
      throw Exception("Failed to fetch today's visitors");
    }
  }

  Future<List<VisitorModel>> getPendingVisitors() async {
    final url = Uri.parse(
        ApiEndpoints.getPendingVisitors); // replace with your endpoint
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? ''; // fetch saved token

    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);

      if (jsonData['status'] == true && jsonData['data'] != null) {
        final List visitorsJson = jsonData['data'];
        debugPrint('pendingVisitorsJson: $visitorsJson');

        return visitorsJson
            .map((visitorJson) => VisitorModel.fromJson(visitorJson))
            .toList();
      } else {
        return []; // no visitors
      }
    } else {
      throw Exception("Failed to fetch pending visitors");
    }
  }

  Future<DashboardSummaryResponse> getDashboardSummary() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? ''; // fetch saved token

    final response = await http.get(
      Uri.parse(ApiEndpoints.getVisitorsCount),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    print("Status Code: ${response.statusCode}");
    print("Response Body: ${response.body}");

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return DashboardSummaryResponse.fromJson(jsonData);
    } else {
      throw Exception(
          "Failed to load dashboard summary: ${response.statusCode}");
    }
  }

  Future<StaffUserModel?> addStaffUser({
    required String name,
    required String email,
    required String mobile,
    required String role,
    required String department,
    required String password,
  }) async {
    final url = Uri.parse(ApiEndpoints.addUsers); // "users" endpoint
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? ''; // fetch saved token
    final body = jsonEncode({
      "name": name,
      "email": email,
      "mobile": mobile,
      "role": role,
      "department": department,
      "password": password,
    });

    final headers = {
      "Content-Type": "application/json",
      // If token needed for auth (after login), add here
      "Authorization": "Bearer $token",
    };

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        return StaffUserModel.fromJson(data['user']); // parse user object
      } else {
        final errorData = jsonDecode(response.body);
        print("User creation failed: ${errorData['message']}");
        return null;
      }
    } catch (e) {
      print("Network error: $e");
      return null;
    }
  }

  static Future<List<UserModel>> getAllUsers() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? ''; // fetch saved token

    final url = Uri.parse(ApiEndpoints.getAllUsers);
    final response = await http.get(url, headers: {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    });

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);
      if (body['success'] == true) {
        List users = body['users'];
        debugPrint('users: ${users.toList()}');
        return users.map((e) => UserModel.fromJson(e)).toList();
      } else {
        throw Exception("Failed to load users");
      }
    } else {
      throw Exception("Error: ${response.statusCode}");
    }
  }

  static Future<Map<String, dynamic>> updateUser(
    int userId,
    Map<String, dynamic> body,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? ''; // fetch saved token

    final url = Uri.parse(
      ApiEndpoints.updateUser.replaceFirst("{id}", userId.toString()),
    );

    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw Exception(
          "Failed to update user: ${response.statusCode} ${response.body}");
    }
  }

  static Future<Map<String, dynamic>> deleteUser(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';

    final url = Uri.parse("${ApiEndpoints.addUsers}/$userId");

    final response = await http.delete(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to delete user: ${response.body}");
    }
  }

  static Future<dynamic> fetchReports({
    String? from,
    String? to,
    String? officer,
    String? department,
    String? organization,
  }) async {
    final queryParams = <String, String>{};
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    if (from != null && from.isNotEmpty) queryParams['from'] = from;
    if (to != null && to.isNotEmpty) queryParams['to'] = to;
    if (officer != null && officer.isNotEmpty) queryParams['officer'] = officer;
    if (department != null && department.isNotEmpty)
      queryParams['department'] = department;
    if (organization != null && organization.isNotEmpty)
      queryParams['organization'] = organization;

    final uri = Uri.parse("${ApiEndpoints.baseUrl}/reports")
        .replace(queryParameters: queryParams);
    print('uri---$uri');
    final response = await http.get(uri, headers: {
      "Authorization": "Bearer ${token}",
    });

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to fetch reports: ${response.body}");
    }
  }

  static Future<Uint8List> exportReportsCsv() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    final uri = Uri.parse("${ApiEndpoints.baseUrl}/reports/export")
        .replace(queryParameters: {"format": "csv"});

    final response = await http.get(uri,
        headers: {"Authorization": "Bearer ${token}", "Accept": "text/csv"});

    if (response.statusCode == 200) {
      return response.bodyBytes; // CSV data as bytes
    } else {
      throw Exception("Failed to export reports: ${response.body}");
    }
  }

  // static Future<bool> submitVisitorCheckIn({
  //   // required String token,
  //   required String name,
  //   required String mobile,
  //   required String email,
  //   required String organization,
  //   required int officerId,
  //   required String purpose,
  //   required String visitorType,
  //   File? photo,
  //   File? idProof,
  // }) async {
  //   try {
  //     debugPrint('visitorType---$visitorType');
  //     final prefs = await SharedPreferences.getInstance();
  //     final token = prefs.getString('token') ?? '';
  //     final url = Uri.parse('${ApiEndpoints.baseUrl}/visitors');

  //     final body = {
  //       "name": name,
  //       "mobile": mobile,
  //       "email": email,
  //       "organization": organization,
  //       "meeting_with": officerId,
  //       "purpose": purpose,
  //       "visitor_type": visitorType,
  //       if (photo != null) "photo": photo,
  //       if (idProof != null) "id_proof": idProof,
  //     };

  //     final response = await http.post(
  //       url,
  //       headers: {
  //         "Authorization": "Bearer $token",
  //         "Content-Type": "application/json",
  //       },
  //       body: jsonEncode(body),
  //     );
  //     debugPrint('response body: ${response.body}');

  //     return response.statusCode == 200 || response.statusCode == 201;
  //   } catch (e) {
  //     throw Exception('Visitor Check-In failed: $e');
  //   }
  // }

  static Future<bool> submitVisitorCheckIn({
    required String name,
    required String mobile,
    required String email,
    required String organization,
    required int officerId,
    required String purpose,
    required String visitorType,
    File? photo,
    File? idProof,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';
      final url = Uri.parse('${ApiEndpoints.baseUrl}/visitors');

      var request = http.MultipartRequest("POST", url);

      request.headers["Authorization"] = "Bearer $token";

      request.fields["name"] = name;
      request.fields["mobile"] = mobile;
      request.fields["email"] = email;
      request.fields["organization"] = organization;
      request.fields["meeting_with"] = officerId.toString();
      request.fields["purpose"] = purpose;
      request.fields["visitor_type"] = visitorType.toLowerCase();
      debugPrint(
          'request.fields["visitor_type"]---${request.fields["visitor_type"]}');
      if (photo != null) {
        request.files
            .add(await http.MultipartFile.fromPath("photo", photo.path));
      }
      if (idProof != null) {
        request.files
            .add(await http.MultipartFile.fromPath("id_proof", idProof.path));
      }

      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);

      debugPrint("response body: ${response.body}");

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      debugPrint('Visitor Check-In failed: $e');
      throw Exception("Visitor Check-In failed: $e");
    }
  }

  static Future<VisitorResponseModel> getAllVisitors() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    final url = Uri.parse('${ApiEndpoints.baseUrl}/visitors');

    final response = await http.get(
      url,
      headers: {"Authorization": "Bearer $token"},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return VisitorResponseModel.fromJson(data);
    } else {
      throw Exception('Failed to fetch visitors: ${response.body}');
    }
  }

  static Future<Map<String, dynamic>> updateVisitorStatus({
    required int visitorId,
    required String status,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    final url = Uri.parse("${ApiEndpoints.baseUrl}/visitors/$visitorId/status");

    final response = await http.put(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
      body: jsonEncode({
        "status": status,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to update visitor status: ${response.body}");
    }
  }

  static Future<Map<String, dynamic>> checkoutVisitor({
    required int visitorId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('token') ?? '';
    final url =
        Uri.parse("${ApiEndpoints.baseUrl}/visitors/$visitorId/checkout");
    debugPrint('Url --$url  ----body---$visitorId');
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token"
      },
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(
          "Failed to checkout visitor: ${response.statusCode} - ${response.body}");
    }
  }

  static Future<OfficerDashboardModel?> getOfficerDashboard() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    final url = Uri.parse("${ApiEndpoints.baseUrl}/officer/dashboard");

    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      debugPrint('dashboard data: $data');
      return OfficerDashboardModel.fromJson(data);
    } else {
      throw Exception("Failed to load officer dashboard");
    }
  }

  static Future<reception.ReceptionVisitorsModel?> getRecVisitors(
      {int? officerId}) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString("token");

    // Use the provided officerId or get from SharedPreferences
    int selectedOfficerId = officerId ?? prefs.getInt('selectedOfficerId') ?? 1;

    final url = Uri.parse(
        "${ApiEndpoints.baseUrl}/reception/visitors?officer_id=$selectedOfficerId");
    print('url---$url');
    final response = await http.get(
      url,
      headers: {
        "Authorization": "Bearer $token",
        "Content-Type": "application/json",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      debugPrint('reception visitors data: $data');
      return reception.ReceptionVisitorsModel.fromJson(data);
    } else {
      throw Exception(
          "Failed to load reception visitors: ${response.statusCode}");
    }
  }
}
