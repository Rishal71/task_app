class RegisterRequest {
  String name;
  String phone;
  String address;
  int branch; // backend expects branch id
  String payment;
  double totalAmount;
  double discountAmount;
  double advanceAmount;
  double balanceAmount;
  String? dateNdTime;
  List<TreatmentDetail> treatments;

  RegisterRequest({
    required this.name,
    required this.phone,
    required this.address,
    required this.branch,
    required this.payment,
    required this.totalAmount,
    required this.discountAmount,
    required this.advanceAmount,
    required this.balanceAmount,
    this.dateNdTime,
    required this.treatments,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "phone": phone,
      "address": address,
      "branch": branch,
      "payment": payment,
      "total_amount": totalAmount,
      "discount_amount": discountAmount,
      "advance_amount": advanceAmount,
      "balance_amount": balanceAmount,
      "date_nd_time": dateNdTime,
      "patientdetails_set": treatments.map((t) => t.toJson()).toList(),
    };
  }
}

class TreatmentDetail {
  int treatmentId;
  int male;
  int female;

  TreatmentDetail({
    required this.treatmentId,
    required this.male,
    required this.female,
  });

  Map<String, dynamic> toJson() {
    return {
      "treatment": treatmentId,
      "male": male,
      "female": female,
    };
  }
}
