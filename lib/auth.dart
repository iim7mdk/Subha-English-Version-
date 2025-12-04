import 'dart:io';
import 'package:path_provider/path_provider.dart';

// دالة الحصول على ملف البيانات
Future<File> getDataFile() async {
  final directory = await getApplicationSupportDirectory();
  final path = '${directory.path}/sign_file.txt';
  return File(path);
}

// دالة التحقق من تسجيل الدخول
Future<bool> checkValue(String username, String password) async {
  final file = await getDataFile();
  if (!await file.exists()) return false;
  final lines = await file.readAsLines();
  for (var line in lines) {
    if (line.contains('username_$username') &&
        line.contains('password_$password')) {
      return true;
    }
  }
  return false;
}

// دالة حفظ مستخدم جديد
Future<void> save(String username, String password, String department) async {
  final file = await getDataFile();
  await file.writeAsString(
      'username_$username, password_$password, department_$department\n',
      mode: FileMode.append);
}
