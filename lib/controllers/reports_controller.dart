import 'package:get/get.dart';
import '../services/api_provider.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class ReportsController extends GetxController {
  var isLoading = false.obs;
  var todayCount = 0.obs;
  var weekCount = 0.obs;
  var monthCount = 0.obs;
  var vipCount = 0.obs;

  var categoryBreakdown = <String, int>{}.obs; // {"Guest": 5, "Vendor": 2}
  var hourlyVisitors = <int, int>{}.obs; // {9: 3, 10: 5, 11: 2}

  @override
  void onInit() {
    super.onInit();
    fetchReports();
  }

  Future<void> fetchReports() async {
    isLoading.value = true;
    final data = await ApiProvider.getReportsData();
    todayCount.value = data["today"];
    weekCount.value = data["week"];
    monthCount.value = data["month"];
    vipCount.value = data["vip"];
    categoryBreakdown.value = Map<String, int>.from(data["categories"]);
    hourlyVisitors.value = Map<int, int>.from(data["hourly"]);
    isLoading.value = false;
  }

  Future<String> exportCSV() async {
    final buffer = StringBuffer();
    buffer.writeln("Category,Count");
    categoryBreakdown.forEach((k, v) => buffer.writeln("$k,$v"));

    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/reports.csv");
    await file.writeAsString(buffer.toString());
    return file.path;
  }

  Future<String> exportPDF() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/reports.pdf");
    await file.writeAsBytes([37, 80, 68, 70]); // just writes "%PDF" header mock
    return file.path;
  }
}
