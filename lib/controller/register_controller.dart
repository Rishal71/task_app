import 'package:flutter/material.dart';
import 'package:task_app/service/register_service.dart';
import '../model/register_model.dart';


class RegisterController with ChangeNotifier {
  final nameCtrl = TextEditingController();
  final whatsappCtrl = TextEditingController();
  final addressCtrl = TextEditingController();
  final totalCtrl = TextEditingController();
  final discountCtrl = TextEditingController();
  final advanceCtrl = TextEditingController();
  final balanceCtrl = TextEditingController();
  final treatments = TextEditingController();
  final addTreatment = TextEditingController();

  String? location;
  String? branch;
  String? payment;
  DateTime? treatmentDate;
  String? hour;
  String? minute;

  List<TreatmentDetail> treatmentDetails = [];

  void setLocation(String? val) {
    location = val;
    notifyListeners();
  }

  void setBranch(String? val) {
    branch = val;
    notifyListeners();
  }

  void setPayment(String? val) {
    payment = val;
    notifyListeners();
  }

  void setTreatmentDate(DateTime val) {
    treatmentDate = val;
    notifyListeners();
  }

  void setHour(String? val) {
    hour = val;
    notifyListeners();
  }

  void setMinute(String? val) {
    minute = val;
    notifyListeners();
  }

  Future<void> saveData(BuildContext context, String token) async {
    // Build ISO datetime string from date + time
    String? fullDateTime;
    if (treatmentDate != null && hour != null && minute != null) {
      final dt = DateTime(
        treatmentDate!.year,
        treatmentDate!.month,
        treatmentDate!.day,
        int.parse(hour!),
        int.parse(minute!),
      );
      fullDateTime = dt.toIso8601String();
    }

    final req = RegisterRequest(
      name: nameCtrl.text,
      phone: whatsappCtrl.text,
      address: addressCtrl.text,
      branch: 164, // TODO: replace with selected branchId from dropdown
      payment: payment ?? "Cash",
      totalAmount: double.tryParse(totalCtrl.text) ?? 0,
      discountAmount: double.tryParse(discountCtrl.text) ?? 0,
      advanceAmount: double.tryParse(advanceCtrl.text) ?? 0,
      balanceAmount: double.tryParse(balanceCtrl.text) ?? 0,
      dateNdTime: fullDateTime,
      treatments: treatmentDetails,
    );

    final service = RegisterService();
    final success = await service.registerPatient(req, token);

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Patient registered successfully")),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registration failed")),
      );
    }
  }
}
