/// API Endpoints placeholders
/// Replace with actual backend URLs when ready

class ApiEndpoints {
  static const base = "https://visitormgtsys.zerovaega.in";
  static const baseUrl = "$base/api";

//base url for images
  static const imageBaseUrl = "$base/storage";

  // Auth
  static const login = "$baseUrl/login";
  static const logout = "$baseUrl/logout";

  // Visitors
  static const createVisitor = "$baseUrl/visitors/create";
  static const getPendingVisitors = "$baseUrl/dashboard/apiPending";
  static const respondToVisitor = "$baseUrl/visitors/respond";
  static const generateToken = "$baseUrl/visitors/token";
  static const todaysVisitors = "$baseUrl/dashboard/apiToday";
  static const getVisitorsCount = "$baseUrl/dashboard/apiSummary";
  //User
  static const addUsers = "$baseUrl/users";
  static const getAllUsers = "$baseUrl/users";
  static const updateUser = "$baseUrl/users/{id}";
  // Queue
  static const triggerQueueDelay = "$baseUrl/queue/delay";

  // Logs
  static const getVisitLogs = "$baseUrl/logs";

  // Reports
  static const getReports = "$baseUrl/reports";
}
