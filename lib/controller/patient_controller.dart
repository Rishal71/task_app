import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:task_app/model/patient_model.dart';
import 'package:task_app/service/patient_service.dart';

class PatientsProvider extends ChangeNotifier {
  PatientsService service = PatientsService();
  List<PatientModel> patient = [];
  bool isload = false;

  Future<void> getPatientProvider() async {
    isload = true;
    notifyListeners();
    try {
      final response = await service.patientsService();
      patient = response ?? [];
      
    } catch (e) {
      log('No Patients Available');
      throw Exception('Patients Not Get :$e');
    } finally {
      isload = false;
      notifyListeners();
    }
  }
}
